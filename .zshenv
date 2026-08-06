# =============================
#
# ログインシェル、インタラクティブシェル、
# そしてシェルスクリプトを実行するコマンドとしてzshが
# 呼ばれた時に読み込まれるファイル
#
# =============================



# >>> lean-ctx shell hook >>>
# 人間の対話シェルではaliasを張らない（agent起動時のみ有効化）
export LEAN_CTX_SHELL_ACTIVATION=agents-only

# Passthrough stubs: ensure _lc/_lc_compress exist in ALL zsh contexts
# (non-interactive subshells, eval, agent harnesses) so aliases that
# reference them degrade gracefully instead of "command not found".
# The full shell-hook.zsh overrides these when loaded via .zshrc.
_lc()          { command "$@"; }
_lc_compress() { command "$@"; }
if [[ -z "$LEAN_CTX_ACTIVE" && -n "$ZSH_EXECUTION_STRING" ]] \
  && [[ "$ZSH_EXECUTION_STRING" != *"__CURSOR_SANDBOX"* ]] \
  && [[ "$ZSH_EXECUTION_STRING" != *"dump_zsh_state"* ]] \
  && [[ "$ZSH_EXECUTION_STRING" != *"lean-ctx hook "* ]] \
  && command -v lean-ctx &>/dev/null; then
  if [[ -n "$LEAN_CTX_AGENT" || -n "$CLAUDECODE" || -n "$CODEBUDDY" || -n "$CODEX_CLI_SESSION" || -n "$GEMINI_SESSION" ]]; then
    export LEAN_CTX_ACTIVE=1
    exec lean-ctx -c "$ZSH_EXECUTION_STRING"
  fi
fi
# <<< lean-ctx shell hook <<<
