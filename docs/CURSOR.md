# Cursor IDE Configuration

## Workspace Settings

This document contains Cursor IDE configuration for the module-toolchains project.

## Recommended Extensions

- Python (Microsoft)
- Pylance
- Ruff (charliermarsh)
- YAML (redhat)
- Docker (Microsoft)
- GitLens

## Editor Settings

```json
{
  "editor.formatOnSave": true,
  "editor.defaultFormatter": "charliermarsh.ruff",
  "editor.rulers": [88, 120],
  "python.linting.enabled": true,
  "python.linting.ruffEnabled": true,
  "python.formatting.provider": "ruff",
  "files.exclude": {
    "**/__pycache__": true,
    "**/*.pyc": true,
    "**/.git": true
  }
}
```

## Keybindings

| Action | Shortcut |
|--------|----------|
| Quick Open | Ctrl+P |
| Command Palette | Ctrl+Shift+P |
| Toggle Terminal | Ctrl+` |
| Format Document | Shift+Alt+F |

## Project-Specific Configuration

- Python path: `src/python/`
- Test directory: `test/python/`
- Documentation: `docs/`

## AI Assistant Settings

- Enable AI code completion
- Enable inline chat
- Context awareness: project-wide
