# My custom theme. Customised for seashell kitty theme.
# Author: Deepak Ramani

unset PROMPT RPROMPT

autoload -U colors && colors

# Use this link to configure theme further - https://thevaluable.dev/zsh-install-configure-mouseless/


function git_prompt_info {
    local output line
    local branch="" oid=""
    local ahead=0 behind=0
    local staged=0 unstaged=0 untracked=0 conflicted=0
    local x y

    output=$(command git status \
        --porcelain=v2 \
        --branch \
        --untracked-files=normal 2>/dev/null) || return

    [[ -n "$output" ]] || return

    while IFS= read -r line; do
        case "$line" in
            "# branch.head "*)
                branch=${line#"# branch.head "}
                ;;
            "# branch.oid "*)
                oid=${line#"# branch.oid "}
                ;;
            "# branch.ab "*)
                local -a counts
                counts=(${=${line#"# branch.ab "}})
                ahead=${counts[1]#+}
                behind=${counts[2]#-}
                ;;
            "1 "* | "2 "*)
                x=${line[3]}
                y=${line[4]}
                [[ "$x" != "." ]] && staged=1
                [[ "$y" != "." ]] && unstaged=1
                ;;
            "u "*)
                conflicted=1
                ;;
            "? "*)
                untracked=1
                ;;
        esac
    done <<< "$output"

    [[ "$branch" == "(detached)" ]] && branch="detached"

    # Branch
    local result="%B%F{045}${branch}%f"

    # Working tree status
    local changes=""

    (( staged ))     && changes+="%F{121}+"
    (( unstaged ))   && changes+="%F{121}*"
    (( untracked ))  && changes+="%F{131}?"
    (( conflicted )) && changes+="%F{160}!"

    if [[ -n "$changes" ]]; then
        result+=" %f[${changes}%f]"
    else
        result+=" %f[%F{77}✔%f]"
    fi

    # Upstream divergence
    if (( ahead > 0 || behind > 0 )); then
        result+=" %f[%F{6}"
        (( ahead > 0 )) && result+="↑${ahead}"
        (( ahead > 0 && behind > 0 )) && result+=" "
        (( behind > 0 )) && result+="↓${behind}"
        result+="%f]"
    fi

    # Commit SHA
    if [[ -n "$oid" && "$oid" != "(initial)" ]]; then
        result+=" %f[%F{219}${oid[1,7]}%f]"
    fi

    # Outer angle brackets
    print -r -- "%f<${result}%f>"

}

PROMPT+='%{$fg[yellow]%}[%*]'
PROMPT+='%F{148}[%1~]%{$reset_color%}' #the number before tilde denotes how many directory levels. 1 means current dir.
PROMPT+=' %(?:%{$yellow1%}➜ :%{$orangered1%}➜ )'
setopt prompt_subst
RPROMPT='$(git_prompt_info)'
