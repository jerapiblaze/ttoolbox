#!/usr/bin/env bash
#!/usr/bin/env zsh

# Update all Docker images
docker images --format '{{.Repository}}:{{.Tag}}' | xargs -L 1 docker pull