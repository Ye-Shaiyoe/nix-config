# nix-config

Konfigurasi personal **NixOS (Flakes)** dengan **Niri** + [Monolith](https://github.com/apolloKapa/monolith).

## Ringkasan Sistem (`nixosbtw`)

| Komponen | Detail |
| --- | --- |
| **OS** | NixOS 26.11 (Zokor) `x86_64` |
| **Device** | ThinkPad T480 (`20L6SJB900`) |
| **CPU** | Intel Core i5-8350U (8) @ 3.60 GHz |
| **GPU** | Intel UHD Graphics 620 @ 1.10 GHz |
| **RAM** | 8 GiB |
| **Display** | 14" `1366x768` @ 60 Hz |
| **Window Manager** | `niri` 26.04 (Wayland) + `monolith` |
| **Display Manager** | SDDM (`sddm-astronaut-theme`) |
| **Terminal** | Alacritty |

<details>
<summary>Fastfetch output</summary>

```text
[akrom@nixosbtw:~]$
          ▗▄▄▄       ▗▄▄▄▄    ▄▄▄▖             akrom@nixosbtw
          ▜███▙       ▜███▙  ▟███▛             --------------
           ▜███▙       ▜███▙▟███▛              OS: NixOS 26.11 (Zokor) x86_64
            ▜███▙       ▜██████▛               Host: 20L6SJB900 (ThinkPad T480)
     ▟█████████████████▙ ▜████▛     ▟▙         Kernel: Linux 6.18.68
    ▟███████████████████▙ ▜███▙    ▟██▙        Display (CMN14C3): 1366x768 in 14", 60 Hz
           ▄▄▄▄▖           ▜███▙  ▟███▛        Window Manager: niri 26.04 (Wayland)
          ▟███▛             ▜██▛ ▟███▛         Terminal: alacritty 0.17.0
         ▟███▛               ▜▛ ▟███▛          CPU: Intel(R) Core(TM) i5-8350U (8) @ 3.60 GHz
▟███████████▛                  ▟██████████▙    GPU: Intel UHD Graphics 620 @ 1.10 GHz
▜██████████▛                  ▟███████████▛    Memory: 7.63 GiB
      ▟███▛ ▟▙               ▟███▛             Disk (/): ext4
     ▟███▛ ▟██▙             ▟███▛              Locale: en_US.UTF-8
    ▟███▛  ▜███▙           ▝▀▀▀▀
    ▜██▛    ▜███▙ ▜██████████████████▛
     ▜▛     ▟████▙ ▜████████████████▛
           ▟██████▙         ▜███▙
          ▟███▛▜███▙         ▜███▙
         ▟███▛  ▜███▙         ▜███▙
         ▝▀▀▀    ▀▀▀▀▘         ▀▀▀▘
```

</details>

## Struktur Direktori

```text
.
├── flake.nix                  # Entrypoint flake, host, Home Manager & devShells
├── flake.lock                 # Lockfile versi nixpkgs & inputs
├── hosts/
│   └── nixosbtw/
│       ├── configuration.nix  # Konfigurasi spesifik host nixosbtw
│       └── hardware-configuration.nix
├── modules/                   # Modul sistem NixOS (boot, desktop, media, virt, packages)
├── home/
│   └── akrom/                 # Konfigurasi Home Manager user akrom (git, bash, dll.)
├── shells/                    # DevShell per project (NyxaraOS, dll.)
└── assets/                    # Aset lokal (wallpaper SDDM, dll.)
```

## Cara Pakai

> [!IMPORTANT]
> Nix Flakes hanya membaca file yang sudah di-track oleh Git. Pastikan jalankan `git add .` setiap kali menambah atau memindahkan file.

### Uji konfigurasi (tanpa membuat boot entry permanen)

```bash
git add .
sudo nixos-rebuild test --flake .#nixosbtw
```

### Terapkan konfigurasi

```bash
git add .
sudo nixos-rebuild switch --flake .#nixosbtw
```

### Update dependencies (`flake.lock`)

```bash
nix flake update
```

### Masuk ke DevShell project

```bash
nix develop ~/Projects/nix-config#nyxara-os
```
