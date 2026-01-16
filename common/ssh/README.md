# SSH Setup Instructions

## Initial Setup

1. **Create socket directory:**
   ```bash
   mkdir -p ~/.ssh/sockets
   chmod 700 ~/.ssh/sockets
   ```

2. **Copy this config:**
   ```bash
   cp config ~/.ssh/config
   chmod 600 ~/.ssh/config
   ```

3. **Add your SSH keys:**
   ```bash
   # Place your keys in ~/.ssh/
   # Update the IdentityFile paths in config
   
   # Set correct permissions
   chmod 600 ~/.ssh/*.pem
   chmod 600 ~/.ssh/id_*
   chmod 644 ~/.ssh/*.pub
   ```

## Testing Multiplexing

```bash
# First connection (establishes master)
ssh aws-sky

# Second connection (reuses master - should be instant)
ssh aws-sky

# Check active connections
ls ~/.ssh/sockets/

# Manually close master connection
ssh -O exit aws-sky
```

## Key Files (NOT committed to git)

Store these securely:
- `skyforge.pem` - AWS key
- `unvcpubkey` - UNVC server key
- `id_ed25519` - GitHub key (generate with: `ssh-keygen -t ed25519 -C "your@email.com"`)

## Troubleshooting

### Permission denied errors
```bash
chmod 600 ~/.ssh/config
chmod 700 ~/.ssh/sockets
chmod 600 ~/.ssh/*.pem
```

### Connection hangs
```bash
# Kill stale socket
rm ~/.ssh/sockets/username@hostname:port

# Retry connection
ssh hostname
```

### Multiplexing not working
```bash
# Test with verbose output
ssh -v hostname

# Look for "Control socket" messages
```

## Security Notes

- Never commit private keys to git
- Use `ssh-agent` for key management
- Rotate keys regularly
- Use different keys for different services
- Consider MFA for critical servers
