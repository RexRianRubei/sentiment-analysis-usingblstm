#!/usr/bin/env bash
# Run from anywhere: bash scripts/run_all.sh
set -euo pipefail
cd "$(dirname "$0")/.."

target=/kaggle/input/datasets/mdismielhossenabir/sentiment-analysis
sudo mkdir -p "$target"
sudo ln -sfn "$PWD/data/raw/sentiment_analysis.csv" "$target/sentiment_analysis.csv"

pixi run --locked reproduce
