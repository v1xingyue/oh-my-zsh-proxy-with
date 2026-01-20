# proxy-with plugin for oh-my-zsh
# Automatically add proxy environment variables to commands prefixed with 'cc'
#
# Usage:
#   cc <command> [args...]
#   cc git clone https://github.com/user/repo.git
#   cc curl https://example.com
#
# This will execute the command with proxy environment variables:
#   export https_proxy=http://127.0.0.1:7890
#   export http_proxy=http://127.0.0.1:7890
#   export all_proxy=socks5://127.0.0.1:7890

# Proxy configuration
PROXY_HTTPS="http://127.0.0.1:7890"
PROXY_HTTP="http://127.0.0.1:7890"
PROXY_ALL="socks5://127.0.0.1:7890"

# Function to execute command with proxy environment variables
cc() {
    if [[ $# -eq 0 ]]; then
        echo "Usage: cc <command> [args...]"
        echo "Example: cc git clone https://github.com/user/repo.git"
        return 1
    fi

    # Execute the command with proxy environment variables
    https_proxy="$PROXY_HTTPS" \
    http_proxy="$PROXY_HTTP" \
    all_proxy="$PROXY_ALL" \
    "$@"
}

# Completion function for cc command
_cc() {
    local curcontext="$curcontext" state line
    typeset -A opt_args

    _arguments -C \
        '1: :->command' \
        '*: :->args'

    case $state in
        command)
            _normal
            ;;
        args)
            _normal
            ;;
    esac
}

# Only register completion if in interactive mode and compdef is available
if [[ -o interactive ]] && (( $+functions[compdef] )); then
    compdef _cc cc
fi
