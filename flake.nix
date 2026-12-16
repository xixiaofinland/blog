{
  description = "Dev shell for the blog (Zola)";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = {nixpkgs, ...}: let
    systems = ["aarch64-darwin" "x86_64-darwin" "x86_64-linux" "aarch64-linux"];
    forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
  in {
    devShells = forAllSystems (pkgs: {
      default = pkgs.mkShell {
        name = "blog";
        packages = with pkgs; [
          zola
          python3
        ];
        shellHook = ''
          echo "📝 blog: $(zola --version). Preview with: zola serve"
        '';
      };
    });
  };
}
