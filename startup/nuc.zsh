# Filter host
if [ "$(hostname)" = "nuc" ]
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
