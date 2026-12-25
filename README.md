# dotfiles

### myconfig files.

 - vim

     + .vimrc

     + .vim/

 - zsh

     + .zshrc

     + .zshenv

     + .zprofile

     + .zsh/

 - tmux

     + .tmux.conf

     + .tmux.d/

 - sheets

     + .sheets/

 - git

     + git_globalconfig

 - python

     + .pythonstartup


## How to use

```sh
$ git clone git@github.com:hachibeeDI/dotfiles.git

$ ./dotfiles/makeenv.sh
```

### chezmoi

Part of this repository is managed by [chezmoi](https://www.chezmoi.io/), with this repository as the source directory.
Files linked by `makeenv.sh` are excluded via `.chezmoiignore`.

 - `dot_*` (`dot_config/`, `dot_gitconfig`, `dot_playwright/`) are applied to `$HOME`
 - `shared_claude/` is distributed to `~/.claude` and `~/.claude-work` by `run_onchange_distribute-shared-claude.sh.tmpl`. It re-runs whenever a file under `shared_claude/` changes

```sh
$ chezmoi init --source "$(pwd)"

$ chezmoi apply
```

### Setup VSCode

```sh
$ ln -s $(pwd)/vscode/settings.json  ~/Library/ApplicationSupport/Code/User/
$ ln -s $(pwd)/vscode/keybindings.json  ~/Library/ApplicationSupport/Code/User/
$ cat vscode/extensions |xargs -L1 code --install-extension

```
