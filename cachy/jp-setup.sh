#!/bin/bash

# システム全体の更新
sudo pacman -Syu

# 日本語入力 (fcitxとMozc) のインストール
sudo pacman -S fcitx5-im fcitx5-mozc

# fcitx5の環境変数を設定
mkdir -p "$HOME/.config/environment.d"
cat > "$HOME/.config/environment.d/80-fcitx5.conf" <<'EOF'
GTK_IM_MODULE=fcitx
QT_IM_MODULE=fcitx
XMODIFIERS=@im=fcitx
INPUT_METHOD=fcitx
SDL_IM_MODULE=fcitx
EOF
