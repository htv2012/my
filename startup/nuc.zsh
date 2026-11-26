if [ "$(hostname)" = "nuc" ]
then
    # Are we inside a ssh session?
    if [[ -n ${SSH_CONNECTION} || -n ${SSH_TTY} ]]
    then
        echo "I'm in an ssh session"
    fi
fi
