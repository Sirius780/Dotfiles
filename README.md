# Dotfiles

> Personal Arch Linux & CachyOS configuration files, custom kernel tweaks, and modular setup scripts.

> [!CAUTION]
> **Work in Progress — Do Not Use**
> This repository is currently under active development and is **not ready for general use**. Scripts and configurations may be incomplete or unstable—use at your own risk.

> [!WARNING]
> **Hardware & System Requirements**
> These dotfiles and setup scripts are tailored exclusively for **Full AMD** systems (CPU + GPU) using **Btrfs** and **systemd-boot**. Running the installation scripts on NVIDIA/Intel hardware or different partition/bootloader setups may break your system.
>
> **Scope & Contributions**
> Pull requests to improve compatibility are welcome, though please keep in mind that this repository is built primarily for my personal workflow and maintained under my own criteria (and for those who share the same setup and philosophy).

---

## System & Environment

| Component | Selection |
| :--- | :--- |
| **Window Manager** | Niri |
| **Display Manager** | sysc-greeter |
| **Shell** | Fish |
| **Terminal** | Foot |
| **App Launcher** | Fuzzel |
| **Notifications** | SwayNC |
| **Panel** | Waybar |
| **Theming** | Matugen & Matuwall (GTK 3/4, Qt5/Qt6, Papirus) |

## Applications & Utilities

* **Editors:** Neovim, Vim
* **File Managers:** Yazi (TUI), Thunar (GUI)
* **Media:** MPV
* **System & Helpers:** Pacman, Paru, Git, XDG Desktop Portal, Modprobed-db

## Repository Layout

```text
Dotfiles/
├── .config/        # Window manager and application configs
├── .local/share/   # Local themes and Matugen templates
├── scripts/        # Modular setup & optimization scripts (00 to 15)
└── Install         # Main deployment entry point
```

### Modular Scripts Overview
* **System & Kernel:** Boot settings (`systemd-boot`), CachyOS repositories, custom kernel compilation, and `modprobed-db`.
* **Performance:** Gaming optimizations and keyring management.
* **Environment:** Package installation (`pacman` / AUR), `sysc-greeter` setup, Papirus folders, Fish shell, and symlink management.

---

## License

Distributed under the **GPL-3.0 License**. See `LICENSE` for more information.


