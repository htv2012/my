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
if [ "$HOST" = "nuc" ]
then
    echo "In nuc"

    if [[ -n ${SSH_CONNECTION} || -n ${SSH_TTY} ]]
    then
        echo In ssh

        if [ -z "$ZELLIJ_SESSION_NAME" ]
        then
            zellij attach || zellij
        fi
    fi
fi
