#!/bin/bash

set -e

TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')
LOG_FILE="/var/log/github-daily-sync.log"
BASE_DIR="$HOME/projects"

PROJECTS=(
    "toolchain-module"
    "ollama-hpcc"
    "ollama-rocky"
    "ollama-mac"
    "ollama-podman"
    "data-structures"
    "module-toolchains"
)

log() {
    echo "[$TIMESTAMP] $1" | tee -a "$LOG_FILE"
}

sync_project() {
    local project=$1
    local project_dir="$BASE_DIR/$project"
    
    if [ -d "$project_dir" ]; then
        cd "$project_dir"
        
        if [ -d ".git" ]; then
            log "Syncing $project..."
            git fetch origin
            git pull origin main 2>/dev/null || git pull origin master 2>/dev/null || log "No remote changes for $project"
            log "Completed sync for $project"
        else
            log "Skipping $project - not a git repository"
        fi
    else
        log "Skipping $project - directory not found"
    fi
}

log "========================================="
log "Starting daily GitHub sync"
log "========================================="

for project in "${PROJECTS[@]}"; do
    sync_project "$project"
done

log "Daily GitHub sync completed"
log "========================================="
