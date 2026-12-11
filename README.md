# My NixOS config, v2
*This is my second try at writing the best config for my needs: work, studying, and gaming. I love NixOS.*

## Installation

### Laptop
- Disk partitioning:
```bash
sudo nix run github:nix-community/disko/latest --extra-experimental-features "nix-command flakes" -- --mode destroy,format,mount --flake "github:katharye/nixos-config-v2#laptop"
```

- System installation:
```bash
sudo nixos-install --flake "github:katharye/nixos-config-v2#laptop"
```

- Rebooting:
```bash
reboot
```
- Clone the repo into the `~/nix` directory (**this is very important**):
```bash
git clone https://github.com/katharye/nixos-config-v2.git ~/nix
```
or 
```bash
git clone git@github.com:katharye/nixos-config-v2.git ~/nix
```
- Now run `home-manager switch`:
```bash
home-manager switch --flake ~/nix
```

---
### Gaming PC (with EAC)
```bash
sudo nix run github:nix-community/disko/latest --extra-experimental-features "nix-command flakes" -- --mode destroy,format,mount --flake "github:katharye/nixos-config-v2#homepc"
```
Before installation, set `mySystem.gaming.eac.enable` to **false** (it is located in `~/nix/nixos/hosts/homepc/configuration.nix`).
```bash
sudo nixos-install --flake "github:katharye/nixos-config-v2#homepc"
```

```bash
reboot
```
- Clone the repo into the `~/nix` directory (**this is very important**):
```bash
git clone https://github.com/katharye/nixos-config-v2.git ~/nix
```
or 
```bash
git clone git@github.com:katharye/nixos-config-v2.git ~/nix
```
- Now run `home-manager switch`:
```bash
home-manager switch --flake ~/nix
```

- After rebooting, set `mySystem.gaming.eac.enable` to **true**.
- Now you can just type `rb` to rebuild your system! 

---

### Server
*soon...*

---
## Updating
- If you use the laptop or server configuration, auto-updates are already enabled!
- If you use the homepc configuration and want to turn on auto-updates, you must turn off the EAC kernel (set `mySystem.gaming.eac.enable` to **false**; it is located in `~/nix/nixos/hosts/homepc/configuration.nix`).
- If you use homepc with EAC, you must update manually:
```bash
# soon...
```
