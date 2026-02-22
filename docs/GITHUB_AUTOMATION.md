# GitHub Automation

This document describes the daily GitHub synchronization process for module-toolchains.

## Overview

The project uses automated daily synchronization to keep local and remote repositories in sync.

## Sync Schedule

- **Frequency**: Daily
- **Time**: Configurable (default: 02:00 UTC)
- **Method**: Automated script execution via cron

## Related Projects

The following projects are included in the sync:
- toolchain-module
- ollama-hpcc
- ollama-rocky
- ollama-mac
- ollama-podman
- data-structures

## Sync Script

The daily sync is performed by `scripts/daily-github-sync.sh`.

### Features

- Pull latest changes from remote
- Detect and report conflicts
- Log sync results
- Handle multiple repositories

### Usage

```bash
./scripts/daily-github-sync.sh
```

### Cron Configuration

Add to crontab:
```bash
0 2 * * * /path/to/projects/module-toolchains/scripts/daily-github-sync.sh >> /var/log/github-sync.log 2>&1
```

## Error Handling

- Failed syncs are logged with timestamp
- Notifications sent on critical failures
- Manual intervention required for unresolved conflicts

## Best Practices

1. Commit local changes before sync
2. Review sync logs regularly
3. Test sync script in development first
4. Keep backup of critical data
