{
  description = "Da mesada ao milhão, um guia de finanças pessoais em Typst";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      each = nixpkgs.lib.genAttrs [
        "aarch64-darwin"
        "x86_64-darwin"
        "aarch64-linux"
        "x86_64-linux"
      ];
      # The fonts live in the repository, so every machine sets the same pages.
      compile = "typst compile --font-path assets/fonts --ignore-system-fonts";
    in
    {
      packages = each (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          default = pkgs.runCommand "da-mesada-ao-milhao.pdf" { nativeBuildInputs = [ pkgs.typst ]; } ''
            cd ${self}
            ${compile} main.typ $out
          '';
        }
      );

      devShells = each (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          default = pkgs.mkShell {
            packages = [
              pkgs.typst
              pkgs.tinymist
              pkgs.typstyle
            ];
            TYPST_IGNORE_SYSTEM_FONTS = "true";
          };
        }
      );
    };
}
