### Create tunnel
```
cloudflared tunnel login
cloudflared tunnel create my-tunnel
```

### Register fqdn
```
cloudflared tunnel route dns my-tunnel '*.yourdomain.com'
```
