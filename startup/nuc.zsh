# Filter host
if [ ! "$(hostname)" = "nuc" ]
then
    exit
fi
echo "In nuc"

if [[ -n ${SSH_CONNECTION} || -n ${SSH_TTY} ]]
then
    echo In ssh
    
fi
