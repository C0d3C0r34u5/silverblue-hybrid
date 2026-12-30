#!/usr/bin/env python3
"""Generate recipes/recipe.yml for BlueBuild from overlay.yaml.

overlay.yaml is the single source of truth; this script translates it into
the BlueBuild recipe (dnf packages, default Flathub flatpaks, files, scripts
and signing) so the overlay CLI and GitHub Actions stay in sync.
"""

from __future__ import annotations

import argparse
import sys
from pathlib import Path

import yaml

ROOT = Path(__file__).resolve().parent.parent
OVERLAY = ROOT / "overlay.yaml"
RECIPE = ROOT / "recipes" / "recipe.yml"

HEADER = """---
# yaml-language-server: $schema=https://schema.blue-build.org/recipe-v1.json
# Generated from overlay.yaml by scripts/generate_recipe.py -- do not edit by hand.
# Change overlay.yaml (or use ./scripts/overlay) and commit both files.
"""


def load_overlay(path: Path = OVERLAY) -> dict:
    if not path.is_file():
        raise SystemExit(f"Overlay file not found: {path}")
    data = yaml.safe_load(path.read_text())
    if not isinstance(data, dict):
        raise SystemExit("overlay.yaml must contain a YAML mapping")
    if data.get("version", 1) != 1:
        raise SystemExit(f"Unsupported overlay version: {data.get('version')!r}")
    return data


def as_list(value) -> list:
    if value is None:
        return []
    if not isinstance(value, list):
        raise SystemExit(f"Expected a list, got: {value!r}")
    return value


def build_recipe(overlay: dict) -> dict:
    image = overlay.get("image") or {}
    base = overlay.get("base") or {}
    packages = overlay.get("packages") or {}
    flatpaks = overlay.get("flatpaks") or {}
    brew = overlay.get("brew") or None
    files = as_list(overlay.get("files"))
    scripts = as_list(overlay.get("scripts"))
    gschema_overrides = [str(x) for x in as_list(overlay.get("gschema_overrides"))]
    systemd = overlay.get("systemd") or {}

    install = [str(x) for x in as_list(packages.get("install"))]
    remove = [str(x) for x in as_list(packages.get("remove"))]
    copr = [str(x) for x in as_list(packages.get("copr"))]
    repos = [str(x) for x in as_list(packages.get("repos"))]
    repos_enable = [str(x) for x in as_list(packages.get("repos_enable"))]
    nonfree = packages.get("nonfree")
    allow_erasing = bool(packages.get("allow_erasing"))
    fp_install = [str(x) for x in as_list(flatpaks.get("install"))]
    fp_remove = [str(x) for x in as_list(flatpaks.get("remove"))]

    modules: list[dict] = []

    # 1. Static files: files/system -> / inside the image
    if files:
        modules.append(
            {
                "type": "files",
                "files": [
                    {
                        "source": str(entry["source"]),
                        "destination": str(entry["destination"]),
                    }
                    for entry in files
                ],
            }
        )

    # 2. Build-time scripts: files/scripts/*.sh
    if scripts:
        modules.append({"type": "script", "scripts": [str(s) for s in scripts]})

    # 3. RPM packages (dnf module)
    if install or remove or copr or repos or repos_enable or nonfree:
        dnf: dict = {"type": "dnf"}
        if copr or repos or repos_enable or nonfree:
            repo_cfg: dict = {}
            if nonfree:
                repo_cfg["nonfree"] = str(nonfree)
            if repos_enable:
                repo_cfg["enable"] = repos_enable
            if copr:
                repo_cfg["copr"] = copr
            if repos:
                repo_cfg["files"] = repos
            dnf["repos"] = repo_cfg
        if install:
            install_cfg: dict = {"packages": install}
            if allow_erasing:
                install_cfg["allow-erasing"] = True
            dnf["install"] = install_cfg
        if remove:
            dnf["remove"] = {"packages": remove}
        modules.append(dnf)

    # 3b. Homebrew (BlueBuild brew module)
    if brew:
        brew_mod: dict = {"type": "brew"}
        for key in (
            "auto-update",
            "update-interval",
            "update-wait-after-boot",
            "auto-upgrade",
            "upgrade-interval",
            "upgrade-wait-after-boot",
            "nofile-limits",
            "brew-analytics",
            "direct-pull",
            "installer-commit",
        ):
            if brew.get(key) is not None:
                brew_mod[key] = brew[key]
        modules.append(brew_mod)

    # 4. System Flatpaks from Flathub (default-flatpaks v1 supports remove)
    if fp_install or fp_remove:
        system_cfg: dict = {
            "repo-url": "https://dl.flathub.org/repo/flathub.flatpakrepo",
            "repo-name": "flathub",
            "repo-title": "Flathub (system-wide)",
        }
        if fp_install:
            system_cfg["install"] = fp_install
        if fp_remove:
            system_cfg["remove"] = fp_remove
        modules.append(
            {
                "type": "default-flatpaks@v1",
                "notify": True,
                "system": system_cfg,
            }
        )

    # 5. Systemd units: files/systemd/{system,user}/ copied + enable/disable
    if systemd:
        systemd_mod: dict = {"type": "systemd"}
        for scope in ("system", "user"):
            scope_cfg = systemd.get(scope) or {}
            scope_out: dict = {}
            for action in ("enabled", "disabled", "masked", "unmasked"):
                vals = as_list(scope_cfg.get(action))
                if vals:
                    scope_out[action] = [str(v) for v in vals]
            if scope_out:
                systemd_mod[scope] = scope_out
        if len(systemd_mod) > 1:
            modules.append(systemd_mod)

    # 6. GSettings overrides (files/gschema-overrides/*.gschema.override)
    if gschema_overrides:
        modules.append({"type": "gschema-overrides", "include": gschema_overrides})

    # 7. Install cosign policy files so signed image verification works
    modules.append({"type": "signing"})

    recipe = {
        "name": str(image.get("name") or "silverblue-hybrid"),
        "description": str(image.get("description") or "Custom Fedora Silverblue hybrid image"),
        "base-image": str(base.get("image") or "quay.io/fedora-ostree-desktops/silverblue"),
        "image-version": str(base.get("version") or "45"),
        "modules": modules,
    }
    return recipe


def render_recipe(overlay: dict) -> str:
    recipe = build_recipe(overlay)
    body = yaml.safe_dump(
        recipe,
        sort_keys=False,
        default_flow_style=False,
        allow_unicode=True,
        width=100,
    )
    return HEADER + body


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true", help="verify recipe is in sync; do not write")
    parser.add_argument("--stdout", action="store_true", help="print the generated recipe instead of writing")
    args = parser.parse_args()

    text = render_recipe(load_overlay())
    if args.stdout:
        sys.stdout.write(text)
        return 0
    if args.check:
        current = RECIPE.read_text() if RECIPE.is_file() else ""
        if current != text:
            print("recipes/recipe.yml is out of sync with overlay.yaml; run ./scripts/overlay sync", file=sys.stderr)
            return 1
        print("recipes/recipe.yml is in sync with overlay.yaml")
        return 0
    RECIPE.parent.mkdir(parents=True, exist_ok=True)
    if not RECIPE.is_file() or RECIPE.read_text() != text:
        RECIPE.write_text(text)
        print(f"Wrote {RECIPE.relative_to(ROOT)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
