{
  description = "Typst book development environment with typix";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    typix = {
      url = "github:loqusion/typix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    flake-utils.url = "github:numtide/flake-utils";

    font-awesome = {
      url = "github:FortAwesome/Font-Awesome";
      flake = false;
    };
  };

  outputs =
    inputs@{
      nixpkgs,
      typix,
      flake-utils,
      ...
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        typixLib = typix.lib.${system};

        src = typixLib.cleanTypstSource ./.;

        commonArgs = {
          typstSource = "main.typ";

          fontPaths = [
            "${pkgs.lato}/share/fonts/lato"
            "${pkgs.libertinus}/share/fonts/truetype"
            "${pkgs.inter}/share/fonts/truetype"
            "${pkgs.source-sans-pro}/share/fonts/truetype"
            "${pkgs.source-sans}/share/fonts/truetype"
            "${pkgs.dejavu_fonts}/share/fonts/truetype"
            "${pkgs.liberation_ttf}/share/fonts/truetype"
          ];

          virtualPaths = [
            {
              dest = "icons";
              src = "${inputs.font-awesome}/svgs/regular";
            }
          ];
        };

        build-drv = typixLib.buildTypstProject (commonArgs // { inherit src; });
        build-script = typixLib.buildTypstProjectLocal (commonArgs // { inherit src; });
        watch-script = typixLib.watchTypstProject commonArgs;
      in
      {
        checks = {
          inherit build-drv build-script watch-script;
        };

        packages.default = build-drv;

        apps = rec {
          default = watch;
          build = flake-utils.lib.mkApp { drv = build-script; };
          watch = flake-utils.lib.mkApp { drv = watch-script; };
        };

        devShells.default = typixLib.devShell {
          inherit (commonArgs) fontPaths virtualPaths;
          packages = [
            watch-script
            pkgs.tinymist
            pkgs.typstyle
          ];
        };
      }
    );
}
