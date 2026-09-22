#!/usr/bin/env nu
nixos-rebuild --flake .#navidrome-proxmox-lxc --target-host nixos@navidrome.lan --sudo  switch