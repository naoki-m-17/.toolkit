# ==========================================
# .toolkit の入口（~/.zshrc から source する）
#
# [構成]
#   zsh/      zsh 起動時に source するもの（alias・関数・プロンプト・フック）
#   bin/      PATH に通す実行ファイル。引数を付けて叩くコマンド
#   libexec/  bin や zsh の関数から呼ぶ補助スクリプト・データ（直接は叩かない）
#
# 読み込むモジュールは下の source の行で選ぶ。使わないものはコメントアウトする。
# ==========================================

# init.zsh の絶対パスから .toolkit のルートを1度だけ取得
export TOOLKIT_DIR="${0:A:h:h}"
local BASE_DIR="$TOOLKIT_DIR/zsh"

# bin/ を PATH に通す（重複は除く）
typeset -U path
path=("$TOOLKIT_DIR/bin" $path)

# zsh/ 内をロード
[[ -f "$BASE_DIR/aliases.zsh" ]]   && source "$BASE_DIR/aliases.zsh"
[[ -f "$BASE_DIR/brew-node-guard.zsh" ]]   && source "$BASE_DIR/brew-node-guard.zsh"
# [[ -f "$BASE_DIR/claude-session.zsh" ]]   && source "$BASE_DIR/claude-session.zsh"
[[ -f "$BASE_DIR/node-provisioner.zsh" ]]   && source "$BASE_DIR/node-provisioner.zsh"
[[ -f "$BASE_DIR/terminal-ui.zsh" ]]   && source "$BASE_DIR/terminal-ui.zsh"
