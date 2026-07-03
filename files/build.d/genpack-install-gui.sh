#!/bin/sh
set -e

# genpack-install-gui を GitHub から取得し release ビルドして /usr/bin へ導入する。
# ビルドツール(rust-bin/git/pkgconfig)は buildtime_packages で Lower に入れてあり
# 最終イメージからは除外される。ビルド副産物・cargo キャッシュが最終イメージへ漏れ
# ないよう、CARGO_HOME も含めすべて一時ディレクトリ配下に閉じ込めてから消す。

BUILD_DIR=$(mktemp -d)
export CARGO_HOME="$BUILD_DIR/cargo"

git clone --depth 1 https://github.com/wbrxcorp/genpack-install-gui.git "$BUILD_DIR/src"
cd "$BUILD_DIR/src"
cargo build --release
install -D -m755 target/release/genpack-install-gui /usr/bin/genpack-install-gui

cd /
rm -rf "$BUILD_DIR"
