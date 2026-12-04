#
# clean up the duplicates in the path
#
PATH=$(rmduppath.py $PATH)
export PATH

#
# Start tmux if a sentinel exists
#
if [[ -e /tmp/start-tmux ]]
then
    mux
fi

#
# host-specific config
#
if [[ "$HOST" = "nuc" || "$HOST" == "lemur" ]]
then
    if [[ -n ${SSH_CONNECTION} || -n ${SSH_TTY} ]]
    then
        if [[ -z "$ZELLIJ_SESSION_NAME" && -e /tmp/zellij.txt ]]
        then
            rm /tmp/zellij.txt
            zellij attach || zellij
            logout
        fi
    fi
fi
