# SSH in a box

A minimal Alpine Linux Docker image with OpenSSH for testing SSH clients.

Some of the others ones I found didn't work for me for various reasons

## Usage

**With password:**
```bash
docker run -d -p 2222:22 -e USER_NAME=testuser -e PASSWORD=mypass ghcr.io/ellie/sshinabox:latest

ssh testuser@localhost -p 2222
```

**With public key:**
```bash
docker run -d -p 2222:22 \
  -e USER_NAME=testuser \
  -e PUBLIC_KEY="$(cat ~/.ssh/id_rsa.pub)" \
  ghcr.io/ellie/sshinabox:latest

ssh testuser@localhost -p 2222
```

## Environment Variables

- `USER_NAME` - Username (default: `testuser`)
- `PASSWORD` - Password (optional)
- `PUBLIC_KEY` - SSH public key for key-based auth (optional)
