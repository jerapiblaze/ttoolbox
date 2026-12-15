#!/usr/bin/env bash
#!/usr/bin/env zsh

# Update all Docker Compose services

# Add --dry-run option if needed
DRY_RUN=false
if [[ "$1" == "--dry-run" ]]; then
    DRY_RUN=true
fi

# Force run as root
if [[ $EUID -ne 0 ]]; then
    echo "This script must be run as root" 
    exit 1
fi

# Ensure jq is installed
if ! command -v jq &>/dev/null; then
    echo "Installing jq..."

    if command -v apt-get &>/dev/null; then
        sudo apt-get update
        sudo apt-get install -y jq
    elif command -v apk &>/dev/null; then
        sudo apk add --no-cache jq
    elif command -v dnf &>/dev/null; then
        sudo dnf install -y jq
    elif command -v yum &>/dev/null; then
        sudo yum install -y jq
    elif command -v brew &>/dev/null; then
        brew install jq
    else
        echo "Unsupported package manager. Install jq manually."
        exit 1
    fi
fi

# Recreate all Docker Compose projects
docker compose ls -a --format json |
jq -r '.[] | [.Name, .ConfigFiles] | @tsv' |
while IFS=$'\t' read -r name config; do
    echo "Recreating: $name"

    # Support multiple Compose configuration files
    IFS=',' read -r -a files <<< "$config"

    args=()
    for file in "${files[@]}"; do
        args+=(-f "$file")
    done

    if [[ "$DRY_RUN" == true ]]; then
        echo "docker compose -p \"$name\" \"${args[@]}\" up -d --force-recreate"
    else
        docker compose -p "$name" "${args[@]}" up -d --force-recreate
    fi
done