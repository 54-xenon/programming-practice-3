# Python 学習用リポジトリ

Python の学習用コードを章ごとにまとめたリポジトリです。
Docker 上の Python 3.12 環境で動かせるようにしています。

## 構成

```
.
├── Dockerfile             # Python 3.12-slim ベースの実行環境
├── docker-conpose.yaml    # コンテナ起動設定（src をマウント）
├── requirements.txt       # 依存パッケージ
└── src/
    ├── chapter10/         # 第10章のコード
    └── chapter11/         # 第11章のコード
```

## 使用ライブラリ

- Flask
- NumPy

## 環境構築

### Docker を使う場合

```bash
# イメージをビルドしてコンテナを起動
docker compose -f docker-conpose.yaml up -d --build

# コンテナに入る
docker compose -f docker-conpose.yaml exec web bash
```

コンテナは起動後に待機状態（`sleep infinity`）になるので、中に入ってスクリプトを実行します。

`./src` はコンテナ内の `/app` にマウントされているため、ホスト側で編集した内容がそのまま反映されます。

```bash
# コンテナ内での実行例
python chapter10/<ファイル名>.py
```

停止するときは:

```bash
docker compose -f docker-conpose.yaml down
```

Flask アプリを動かす場合、ポート `5000` がホストに公開されています（`http://localhost:5000`）。
コンテナ外からアクセスするには `app.run(host="0.0.0.0")` で起動してください。

### ローカルで動かす場合

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt

python src/chapter10/<ファイル名>.py
```
# programming-practice-3
