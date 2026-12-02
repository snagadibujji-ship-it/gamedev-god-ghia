#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TARGET="${1:-help}"

install_node_pkg() {
  local dir="$ROOT_DIR/$1"
  if [ -f "$dir/package.json" ]; then
    echo "==> Installing Node dependencies in $1"
    (cd "$dir" && npm install && npm run build 2>/dev/null || true)
  fi
}

install_py_pkg() {
  local dir="$ROOT_DIR/$1"
  if [ -f "$dir/pyproject.toml" ]; then
    echo "==> Syncing Python environment in $1"
    if command -v uv >/dev/null 2>&1; then
      (cd "$dir" && uv sync || true)
    else
      (cd "$dir" && pip install -e . || true)
    fi
  fi
}

case "$TARGET" in
  unity)
    install_node_pkg "engines/unity/ghia-unity-node"
    install_py_pkg "engines/unity/ghia-unity-playtest"
    ;;
  unreal)
    install_node_pkg "engines/unreal/ghia-unreal-stdio/stdio-wrapper"
    ;;
  godot)
    install_node_pkg "engines/godot/ghia-godot-desktop"
    install_node_pkg "engines/godot/ghia-godot-node"
    ;;
  blender)
    install_py_pkg "engines/blender/ghia-blender-relay"
    install_py_pkg "engines/blender/ghia-blender-mcp"
    install_py_pkg "engines/blender/ghia-blender-server"
    install_node_pkg "engines/blender/ghia-blender-skills"
    ;;
  cross-engine)
    install_node_pkg "engines/cross-engine/ghia-all-in-one"
    install_py_pkg "engines/cross-engine/ghia-playtester"
    ;;
  all)
    "$0" unity
    "$0" unreal
    "$0" godot
    "$0" blender
    "$0" cross-engine
    ;;
  *)
    echo "Usage: $0 {unity|unreal|godot|blender|cross-engine|all}"
    exit 1
    ;;
esac
