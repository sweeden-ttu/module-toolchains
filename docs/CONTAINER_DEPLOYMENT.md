# Container Deployment Guide

## Podman Configuration

This document describes the Podman container deployment for module-toolchains.

## Ports

| Service | Port |
|---------|------|
| Primary Service | 55077 |
| Secondary Service | 66044 |

## Container Setup

### Prerequisites

- Podman installed
- Sufficient disk space for images
- Network access for pulling images

### Building the Container

```bash
podman build -t module-toolchains .
```

### Running the Container

```bash
podman run -d \
  -p 55077:55077 \
  -p 66044:66044 \
  --name module-toolchains \
  module-toolchains
```

### Environment Variables

| Variable | Description | Default |
|----------|-------------|---------|
| TOOLCHAIN_TYPE | Type of toolchain | default |
| BUILD_TARGET | Build target (musl/glibc) | glibc |
| HPCC_ENDPOINT | HPCC connection endpoint | localhost |

### Volume Mounts

Mount necessary directories for persistent data:

```bash
-v /path/to/data:/data:Z
```

### Networking

The container exposes the following ports:
- `55077` - Primary service port
- `66044` - Secondary service port

## Management Commands

### Start Container
```bash
podman start module-toolchains
```

### Stop Container
```bash
podman stop module-toolchains
```

### View Logs
```bash
podman logs -f module-toolchains
```

### Check Status
```bash
podman ps | grep module-toolchains
```

## Troubleshooting

1. Port already in use: Check for conflicts with `podman ps`
2. Permission issues: Ensure proper SELinux labels
3. Network issues: Verify podman network configuration
