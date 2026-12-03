alias ..='cd ..'
alias ll='ls -alF --color=auto'
alias grep='grep --color=auto'
alias gs='git status --short --branch'
alias gd='git diff'
alias gds='git diff --staged'

prompt_command() {
    local exit_code=$?
    local prompt_mark
    local git_info=""

    if (( exit_code == 0)); then
        prompt_mark='\[\e[1;38;5;78m\]❯'
    else
        prompt_mark='\[\e[1;38;5;203m\]❯'
    fi

    if declare -F __git_ps1 >/dev/null; then
        git_info="$(__git_ps1 " (%s)")"
    fi

    # 時刻
    PS1='\[\e[0;38;5;246m\]\t '

    # ディレクトリ
    PS1+='\[\e[1;38;5;81m\]\w'

    # Gitブランチ
    PS1+="\[\e[0;38;5;214m\]${git_info}"

    PS1+='\[\e[0m\]\n'
    PS1+="${prompt_mark}"
    PS1+='\[\e[0m\] '

}
PROMPT_COMMAND=prompt_command
