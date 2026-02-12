# git-xet-nix

This flake provides prebuilt git-xet releases so you can use newer versions without compiling from source or waiting for nixpkgs. It is intended to track official releases and package them for Nix and NixOS users.

## Usage

### flake.nix

```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    git-xet-nix.url = "github:mert-kurttutan/git-xet-nix";
  };

  outputs = { self, nixpkgs, git-xet-nix }:
    let
      system = "x86_64-linux"; # or your system
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        buildInputs = [
          git-xet-nix.packages.${system}.default
        ];
      };
    };
}
```

## Development

```
# Clone the repository
git clone https://github.com/mert-kurttutan/git-xet-nix
cd git-xet-nix

# Build locally
nix build

# Test the build
./result/bin/git-xet --version

```

## Attribution

- git-xet is developed by Hugging Face.
- Nix and NixOS are part of the Nix ecosystem.

## Contributing

Contributions are welcome. Please review your changes before submitting.
