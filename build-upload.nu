#!/usr/bin/env nu

let build_path = nix build ".#proxmox-lxc" --json | from json | get outputs.0.out
let image_tarball =  (glob $"($build_path)/tarball/*.tar.xz" | first)

let token = $env.PROXMOX_API_TOKEN
let headers = {
    Authorization: $token
}

let proxmox_base_url = "https://proxmox.lan:8006"
let storage_url = $"($proxmox_base_url)/api2/json/nodes/proxmox/storage/local/content"

let target_volid = "local:vztmpl/nginx-proxy-image.tar.xz"

print $"Checking for ($target_volid).."
let existing_images = (http get --insecure --headers $headers $storage_url).data | select volid
print $existing_images

let target_volid = "local:vztmpl/nginx-proxy-image.tar.xz"

let file_exists = ($existing_images | any { |it| $it.volid == $target_volid })

if $file_exists {
    print $"File ($target_volid) already exists on Proxmox. Removing old version..."
    let delete_url = $"($proxmox_base_url)/api2/json/nodes/proxmox/storage/local/content/vztmpl/nginx-proxy-image.tar.xz"
    http delete --insecure --headers $headers $delete_url
}

print $"Uploading ($image_tarball)..."
let upload_url = $"($proxmox_base_url)/api2/json/nodes/proxmox/storage/local/upload"
curl -k --fail -X POST $upload_url -H $"Authorization: ($token)" -F $"content=vztmpl" -F $"filename=@($image_tarball);filename=nginx-proxy-image.tar.xz"