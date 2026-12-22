#!/bin/bash
# Checks that start.sh left this machine as intended. Run after start.sh.
cd "$(dirname "$0")/.." || exit 1
repo=$(pwd)
fail=0
check() { # check <description> <command...>
    if "${@:2}" >/dev/null 2>&1; then echo "✅ $1"; else echo "❌ $1"; fail=1; fi
}

if [ "$(uname -s)" = Linux ]; then
    prefix=/home/linuxbrew/.linuxbrew
    eval "$($prefix/bin/brew shellenv)"
    check "brew prefix owned by $(id -un)" test -O "$prefix"
    check "brew Cellar writable" test -w "$prefix/Cellar"
    check "no root-owned files in HOME" test -z "$(find "$HOME" -user root -print -quit)"
    for t in atuin k9s lazydocker pass-cli gh fzf micro kubectx; do
        check "$t comes from brew in zsh" zsh -ic "[[ \$(command -v $t) == $prefix/* ]]"
    done
fi

for link in .zshrc .tmux.conf .config/atuin/config.toml .claude/statusline-command.sh \
    .oh-my-zsh/custom/functions.zsh .oh-my-zsh/custom/themes/adr.zsh-theme; do
    check "symlink ~/$link" bash -c "[[ -e '$HOME/$link' && \$(readlink '$HOME/$link') == '$repo'/* ]]"
done

out=$(zsh -ic exit 2>&1)
check "zsh starts without missing tools or plugins" bash -c '! grep -qE "not found|command not found" <<<"$1"' _ "$out"
[ $fail = 0 ] || echo "$out"
exit $fail
