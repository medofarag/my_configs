source ~/.config/bash/aliases.sh
source ~/.config/bash/functions.sh

export HISTSIZE=10000
export HISTFILESIZE=20000
export HISTCONTROL=ignoredups:erasedups
export PROMPT_COMMAND="history -a; history -c; history -r; $PROMPT_COMMAND"

# eval $(ssh-agent)
eval "$(zoxide init bash)"

# source ~/.local/share/blesh/ble.sh
