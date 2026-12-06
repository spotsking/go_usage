#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/opencode"
PLUGIN_DIR="$CONFIG_DIR/plugins/go-usage"
COMMAND_DIR="$CONFIG_DIR/command"

mkdir -p "$PLUGIN_DIR" "$COMMAND_DIR"

# 升级 V1 单文件插件时移除旧文件，避免同一插件重复加载。
rm -f "$CONFIG_DIR/plugins/go-usage.ts"

cp "$REPO_DIR/server.ts" "$REPO_DIR/tui.ts" "$REPO_DIR/rpc.ts" "$PLUGIN_DIR/"
cp "$REPO_DIR/go-usage.md" "$COMMAND_DIR/go-usage.md"

echo "go-usage 插件已安装到 $PLUGIN_DIR"
echo "/go-usage 命令已安装到 $COMMAND_DIR/go-usage.md"
echo "OpenCode 会自动加载插件；如未生效，执行 opencode reload。"
