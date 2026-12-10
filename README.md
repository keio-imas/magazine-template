# 同人誌テンプレート

Typstで同人誌を作成するためのテンプレートです。

## ビルド

TypstとMakeをインストールし、プロジェクトのルートで実行します。

```sh
make
```

`main.typ` から `build/magazine.pdf` を生成します。

サンプルをビルドする場合は、次のコマンドで `build/sample_magazine.pdf` を生成できます。

```sh
SAMPLE=1 make
```

変更時に自動で再ビルドする場合は `make watch`（サンプルは `SAMPLE=1 make watch`）を使います。

## ライセンス

[MIT License](LICENSE)

