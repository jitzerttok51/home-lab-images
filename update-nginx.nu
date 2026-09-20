#!/usr/bin/env nu
nixos-rebuild --flake .#nginx-proxmox-lxc --target-host nixos@192.168.0.157 --sudo  switch