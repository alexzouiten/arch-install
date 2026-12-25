# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# Prevent doublesourcing
if [[ -z "${BASHRCSOURCED}" ]] ; then
  BASHRCSOURCED="Y"
  if [ $USER == "root" ]; then
      PS1='\[\033[01;31m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]# '
  else
      PS1='\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$ '
  fi
fi

if [[ -r /usr/share/bash-completion/bash_completion ]]; then
  . /usr/share/bash-completion/bash_completion
fi

alias sudo='sudo '
alias ls='ls -AxF --color --group-directories-first'
alias ll='ls -lh --time-style=long-iso'
alias grep='grep -s --color=auto'
alias r='ranger --clean'

export EDITOR=vim
export HISTSIZE=
export HISTFILESIZE=
export HISTCONTROL=erasedups:ignorespace
