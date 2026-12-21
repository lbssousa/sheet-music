{
  description = "Sheet music by lbssousa: LilyPond 2.26.0 devshell";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      lilypondVersion = "2.26.0";
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
    in
    {
      devShells = forAllSystems (
        pkgs:
        assert pkgs.lib.assertMsg (pkgs.lilypond.version == lilypondVersion)
          "Esperava LilyPond ${lilypondVersion}, mas o nixpkgs fixado traz ${pkgs.lilypond.version}.";
        {
          default = pkgs.mkShell {
            packages = [ pkgs.lilypond ];
            # Fontconfig que enxerga a EB Garamond do TeX Live (usada nas partituras).
            FONTCONFIG_FILE = pkgs.makeFontsConf {
              fontDirectories = [ "${pkgs.texlivePackages.ebgaramond.tex}/fonts/opentype" ];
            };
            shellHook = ''
              echo "LilyPond $(lilypond --version | head -n1 | awk '{print $3}')"
            '';
          };
        }
      );

      formatter = forAllSystems (pkgs: pkgs.nixfmt-rfc-style);
    };
}
