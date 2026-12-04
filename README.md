# nixos-config-v2
This is my second try at writing the best config for my needs: work, studying and gaming. I love NixOS 


```bash
sudo nix run github:nix-community/disko/latest --extra-experimental-features "nix-command flakes" -- --mode destroy,format,mount --flake "github:katharye/nixos-config-v2#laptop"
```

```bash
sudo nixos-install --flake "github:katharye/nixos-config-v2#laptop"
```

```bash
reboot
```
