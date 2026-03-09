#!/usr/bin/env bash
set -e

echo "==== Installing maa-cli ===="

# 安装 maa-cli
curl -fsSL https://raw.githubusercontent.com/MaaAssistantArknights/maa-cli/main/install.sh | bash

# 重新加载 PATH（避免 shell 没刷新）
export PATH="$HOME/.local/bin:$PATH"

echo "==== Installing MaaCore ===="

# 安装 MaaCore 和资源
maa install

echo "==== Done ===="
echo "Check version:"
maa --version