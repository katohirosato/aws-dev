#!/bin/bash
devcontainer templates apply \
  --template-id ghcr.io/katohirosato/aws-dev/aws-dev \
  --omit-paths '[
    ".git/*",
    ".gitignore",
    ".github/workflows/init.yaml",
    ".github/workflows/template.yaml",
    ".devcontainer/config",
    ".devcontainer/.env",
    ".devcontainer/gitconfig",
    ".devcontainer/devcontainer-lock.json",
    "devcontainer-template.json",
    "history.sh",
    "README.md",
    "cdk-elements/*"
  ]';

aidlc config --harness kiro --mcp defaults;
aidlc config --harness claude --mcp defaults;
