#######################################################
# ZSH Keybindings
#######################################################

copy-to-system-clipboard() { print -rn -- "$BUFFER" | wl-copy }
paste-from-system-clipboard() { LBUFFER+=$(wl-paste) }

# Replace current command with another command keeping its arguments
change-cmd() {
    zle beginning-of-line
    zle kill-word
}

# Append ` | wl-copy` to the current command, so that its output gets copied
copy-command-output() {
    if [[ -z "$BUFFER" ]]; then
        zle -M "No command to copy"
        return
    fi

    BUFFER="${BUFFER} | wl-copy"
    zle end-of-line
}

zle -N copy-to-system-clipboard
zle -N paste-from-system-clipboard
zle -N change-cmd
zle -N copy-command-output


# bindkey -v                                        # vim-style key bindings
bindkey -e                                        # emacs key bindings
bindkey ' ' magic-space                           # do history expansion on space
bindkey '^Y' copy-to-system-clipboard             # ctrl + Y
bindkey '^P' paste-from-system-clipboard          # ctrl + P
bindkey '^D' backward-kill-line                   # ctrl + D
bindkey '^F' kill-line                            # ctrl + F
bindkey '^B' backward-word                        # ctrl + B
bindkey '^W' forward-word                         # ctrl + W
bindkey '^[[1;5D' backward-word                   # ctrl + <-
bindkey '^[[1;5C' forward-word                    # ctrl + ->
bindkey '^[b' backward-kill-word                  # ALT + b
bindkey '^[w' kill-word                           # ALT + w
bindkey '^[x' change-cmd                          # ALT + x
bindkey '^[[3~' delete-char                       # delete
bindkey '^[[5~' beginning-of-buffer-or-history    # page up
bindkey '^[[6~' end-of-buffer-or-history          # page down
bindkey '^[[H' beginning-of-line                  # home
bindkey '^[[F' end-of-line                        # end
bindkey '^[[Z' copy-command-output                # shift + tab
