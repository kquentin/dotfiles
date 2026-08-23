# must stay first
# p10k instant prompt swallows anything that reads from the console.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k"
plugins=(git zsh-syntax-highlighting zsh-autosuggestions)
source "$ZSH/oh-my-zsh.sh"

# not versioned, generate with: p10k configure
[[ -f ~/.p10k.zsh ]] && source ~/.p10k.zsh

export PATH="$HOME/.local/bin:$PATH"

alias ls='eza -la --icons=auto --git --group-directories-first'
alias l='eza -lah --icons=auto --git --group-directories-first'
alias ll='eza -lh --icons=auto --git --group-directories-first'
alias lt='eza --tree --level=2 --icons=auto --git-ignore'

alias awsdevon_lcdmdv='export AWS_PROFILE=lcdmdv'
alias awsdevon_capindice='export AWS_PROFILE=capindice'
alias awsdevon_qko='export AWS_PROFILE=qko'
alias awsdevon_sanspresure='export AWS_PROFILE=sanspresure'
alias awsdevoff='unset AWS_PROFILE'

export PYENV_ROOT="$HOME/.pyenv"
if [[ -d "$PYENV_ROOT/bin" ]]; then
  export PATH="$PYENV_ROOT/bin:$PATH"
  eval "$(pyenv init -)"
fi

# must come after pyenv
# pyenv puts wrapper scripts named python and pip at the front of PATH
[[ -f /data/Workspaces/_tools/.venv/bin/activate ]] && source /data/Workspaces/_tools/.venv/bin/activate

export NVM_DIR="$HOME/.nvm"
[[ -s "$NVM_DIR/nvm.sh" ]] && source "$NVM_DIR/nvm.sh"
[[ -s "$NVM_DIR/bash_completion" ]] && source "$NVM_DIR/bash_completion"

export PNPM_HOME="$HOME/.local/share/pnpm"
[[ ":$PATH:" == *":$PNPM_HOME/bin:"* ]] || export PATH="$PNPM_HOME/bin:$PATH"
