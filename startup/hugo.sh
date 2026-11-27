# Enable Hugo completion
if which hugo 2> /dev/null > /dev/null
then
    source <( hugo completion $(basename $SHELL) )
fi
