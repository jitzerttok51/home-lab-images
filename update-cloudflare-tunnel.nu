#!/usr/bin/env nu
nixos-rebuild --flake .#cloudflare-tunnel-proxmox-lxc --target-host nixos@192.168.112.19 --sudo  switch