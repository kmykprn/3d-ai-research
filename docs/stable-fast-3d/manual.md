# stable-fast-3d manual

- 前提: `pyproject.toml`、`texture_baker/pyproject.toml`、`uv_unwrapper/pyproject.toml` は作成済みであること
- 前提: Python 3.11、CUDA が使える PyTorch 実行環境、Poetry が入っていること
- 作業ディレクトリへ移動する
	`cd /home/yikeda/work/3d-ai-research/projects/stable-fast-3d`
- 依存関係をインストールする
	`poetry install`
- Hugging Face のモデル利用申請を行う
	https://huggingface.co/stabilityai/stable-fast-3d
- Hugging Face で read 権限付き token を作成する
	https://huggingface.co/settings/tokens
- Poetry の仮想環境で Hugging Face にログインする
	`poetry run huggingface-cli login`
- 動作確認として 1 枚のサンプル画像で推論を実行する
	`poetry run python run.py demo_files/examples/chair1.png --device cuda --output-dir output/chair1 --texture-resolution 1024 --remesh_option none --target_vertex_count -1 --batch_size 1`
- 同じ内容をシェルスクリプトで実行したい場合は次を実行する
	`./run_chair1.sh`
- 出力先や画像を変えたい場合は環境変数で上書きできる
	`SF3D_IMAGE_PATH=demo_files/examples/tree.png SF3D_OUTPUT_DIR=output/tree ./run_chair1.sh`
- 実行が成功すると `output/chair1/0/input.png` と `output/chair1/0/mesh.glb` が出力される
- `uv_unwrapper` と `texture_baker` の import だけ確認したい場合は次を実行する
	`poetry run python -c "import texture_baker._C, uv_unwrapper._C; print('ok')"`
- CLI の使い方を確認したい場合は次を実行する
	`poetry run python run.py --help`
- CPU で実行したい場合は `--device cpu` を付ける
- TensorRT の warning が出ても、推論が最後まで完了していれば当面は問題ない