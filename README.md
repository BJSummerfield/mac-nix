# My macOS & NixOS Configuration

This repository contains my personal [NixOS](https://nixos.org/) configuration for macOS, tailored for a seamless development experience. It uses [nix-darwin](https://github.com/LnL7/nix-darwin) to manage system settings, applications, and development tools, ensuring a reproducible and declarative setup.

## Prerequisites

Before you begin, ensure you have the following installed:

- **Nix:** The package manager that powers this configuration.
- **nix-darwin:** The foundation for managing macOS with Nix.

## Customization

This configuration is designed to be easily customizable. To tailor it to your own needs, you can modify the following files:

- **`config/packages.nix`**: Add or remove packages to suit your workflow.
- **`home/`**: Adjust the dotfiles, shell settings, and program configurations to your liking.
- **`overlays/`**: Create new overlays to add custom packages or modify existing ones.

## Contributing

Contributions are welcome! If you have any suggestions or improvements, please open an issue or submit a pull request.
