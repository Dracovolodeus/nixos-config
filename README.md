<h1 align="center">❄️ My NixOS Configuration</h1>

<p align="center">
  </br>
  <img src="https://img.shields.io/github/languages/count/Dracovolodeus/nixos-config?style=for-the-badge&labelColor=313244&color=b4befe">
  <img src="https://img.shields.io/github/repo-size/Dracovolodeus/nixos-config?style=for-the-badge&labelColor=313244&color=b4befe">
  <img src="https://img.shields.io/github/last-commit/Dracovolodeus/nixos-config?style=for-the-badge&labelColor=313244&color=b4befe">
  </br>
</p>

## 📚 About

<img src=".github/assets/1.png" alt="Screenshot" align="right" width="500px">

</br>

 - OS: [**`NixOS`**](https://nixos.org/)
 - WM: [**`Niri`**](https://github.com/YaLTeR/niri)
 - Desktop Shell: [**`Noctalia Shell`**](https://noctalia.dev/)
 - Terminal: [**`Kitty`**](https://github.com/kovidgoyal/kitty)
 - Shell: [**`Fish`**](https://github.com/fish-shell/fish-shell)

</br>

<!-- Features -->
## 💫 Features
- **🏡 Home Manager Integration: lots of stuff configured.**
- **🎨 Catppuccin Mocha Theme: A warm blend of rich dark and soft pastels.**
- **🔳 All hotkeys are honed for maximum productivity.**

<!-- HOTKEYS -->
## 🔥🔑 Hotkeys

- **Open the terminal** - `Super + Enter`
- **Open the browser** - `Super + Shift + F`
- **Open the file manager** - `Super + Shift + T`
- **Set a random wallpaper** - `Super + Alt + W`
- **Select a wallpaper** - `Super + Ctrl + W`
- **Switch the keyboard layout** - `Shift + Alt`
- **Open the application menu** - `Super + R`
- **Take a screenshot** - `Print`
- **Switch to another workspace** - `Super + 1…0`
- **Move the column to another workspace** - `Super + Shift + 1…0`
- **Toggle floating mode** - `Super + Shift + E`

See the [Niri configuration](features/modules/home-manager/programs/wayland-compositors/niri/default.nix) for the other hotkeys.

## 💻 Installation
1. **Install NixOS**: If you haven't already installed NixOS, follow the [NixOS Installation Guide](https://nixos.org/manual/nixos/stable/#sec-installation) for detailed instructions.
2. **Clone the Repository:**
```bash
git clone https://github.com/Dracovolodeus/nixos-config.git /nixos-config
cd /nixos-config
```

3. **Copy the host configuration for your machine** (replace `my-host` with your hostname):
```bash
cd /nixos-config/features/hosts
cp -r tuf my-host
cd my-host
```

4. **Replace the host's hardware configuration with your own:**
```bash
cp /etc/nixos/hardware-configuration.nix hardware.nix
```

5. **Adapt `configuration.nix` and the host modules to your hardware:**
```bash
nano configuration.nix
```

6. **Set up your user account and Home Manager configuration:** Replace `draco` in `users.users.draco` with your username and update the description. If your username is `draco`, skip the copy.
```bash
nano modules/system/users/default.nix
cd /nixos-config/features/users
cp -r draco "$USER"
cd "$USER"
```

7. **Customize Home Manager and your wallpapers if necessary:**
* ```bash
  nano home-manager/home.nix
  ```

* ```bash
  # For wallpapers
  cd wallpapers
  
  # Add wallpaper
  cp <path_to_wallpaper> ./
  
  # Remove wallpaper
  rm <wallpaper>
  ```
8. **Edit the `flake.nix` file:**
```diff
      hosts = [
--      {
--        # Asus Tuf A15
--        hostName = "tuf";
--        stateVersion = "25.11";
--        system = "x86_64-linux";
--      }
++      {
++        hostName = "<your_host_name>";
++        stateVersion = "<your_state_version>";
++        system = "<your_system>";
++      }
      ];

      users = [
--      {
--        userName = "draco";
--        homeStateVersion = "25.11";
--        system = "x86_64-linux";
--      }
++      {
++        userName = "<your_username>";
++        homeStateVersion = "<your_home_manager_state_version>";
++        system = "<your_system>";
++      }
      ];
```
9. **Rebuilding:**
```bash
  cd /nixos-config
  git add -A
  sudo nixos-rebuild switch --flake ./#my-host
  home-manager switch --flake "./#$USER"
```

## 📘 Note
The screen resolution I use is 1920x1080, which means if you use a different one some things might be in the wrong position. Feel free to fork this repository and make your own edits!
