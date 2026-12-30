#!/bin/bash
set -euo pipefail

npm install --global @devcontainers/cli aws-cdk typescript @openai/codex
uv venv ~/.venv --python 3.14
uv pip install --python ~/.venv/bin/python 'boto3[crt]'

curl -fsSL https://cli.kiro.dev/install | bash

mkdir -p ~/.kiro/skills ~/.claude/skills ~/.agents/skills ~/.codex

# agent-toolkit は ~/.kiro などの存在でエージェントを検出するため、mkdir の後に実行する
aws configure agent-toolkit --yes --region us-east-1

curl -fsSL https://github.com/awslabs/aidlc-workflows/releases/latest/download/install.sh | sh
sudo ln -sf "$HOME/.local/bin/aidlc" /usr/local/bin/aidlc
