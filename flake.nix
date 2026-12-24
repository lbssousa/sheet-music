{
  description = "Sheet music by lbssousa: LilyPond 2.26.0 + TeX Live devshell";

  inputs = {
    # TeX Live 2026 (texlive-nix), o mesmo conjunto do laudis-canticum
    texlive-nix.url = "github:lbssousa/texlive-nix";
    # Mesmo nixpkgs do texlive-nix, para o texlive.bin vir do cache binário dele
    nixpkgs.follows = "texlive-nix/nixpkgs";
  };

  outputs =
    {
      self,
      nixpkgs,
      texlive-nix,
    }:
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
        assert pkgs.lib.assertMsg (
          pkgs.lilypond.version == lilypondVersion
        ) "Esperava LilyPond ${lilypondVersion}, mas o nixpkgs fixado traz ${pkgs.lilypond.version}.";
        let
          # O overlay vale só para o TeX Live: aplicá-lo ao pkgs inteiro mudaria
          # o TeX Live de build do LilyPond e o tiraria do cache binário.
          texPkgs = pkgs.extend texlive-nix.overlays.default;
          texlivePkg = texPkgs.texliveMinimal.withPackages (
            ps: with ps; [
              babel-latin
              babel-portuges
              booktabs
              csquotes
              ebgaramond
              enumitem
              epstopdf-pkg
              float
              fontspec
              geometry
              hyperref
              hyphen-latin
              hyphen-portuguese
              l3packages
              latex-bin
              latexindent
              latexmk
              libertine
              listings
              luacolor
              luamplib
              luatex85
              luatexbase
              memoir
              metapost
              metre
              microtype
              paracol
              pgf
              quoting
              relsize
              stackengine
              standalone
              subfiles
              texcount
              textcase
              tikzmark
              tools
              varwidth
              xcolor
              xetex
              xkeyval
              xpatch
              xstring
            ]
          );
        in
        {
          default = pkgs.mkShell {
            packages = [
              pkgs.lilypond
              texlivePkg
            ];
            # Fontconfig que enxerga a EB Garamond do TeX Live (usada nas partituras).
            FONTCONFIG_FILE = pkgs.makeFontsConf {
              fontDirectories = [ "${texPkgs.texlivePackages.ebgaramond.tex}/fonts/opentype" ];
            };
            shellHook = ''
              echo "LilyPond $(lilypond --version | head -n1 | awk '{print $3}')"
              echo "$(lualatex --version | head -n1)"
            '';
          };
        }
      );

      formatter = forAllSystems (pkgs: pkgs.nixfmt-rfc-style);
    };
}
