#!/usr/bin/env bash

# コマンドが失敗したらスクリプトを終了
set -euo pipefail

# スクリプトファイル自身が置かれているディレクトリへ移動
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$SCRIPT_DIR"

# 実行
poetry run python run.py \
  "${SF3D_IMAGE_PATH:-demo_files/examples/chair1.png}" \
  --device "${SF3D_DEVICE:-cuda}" \
  --output-dir "${SF3D_OUTPUT_DIR:-output/chair1}" \
  --texture-resolution "${SF3D_TEXTURE_RESOLUTION:-1024}" \
  --remesh_option "${SF3D_REMESH_OPTION:-none}" \
  --target_vertex_count "${SF3D_TARGET_VERTEX_COUNT:--1}" \
  --batch_size "${SF3D_BATCH_SIZE:-1}" \
  "$@"