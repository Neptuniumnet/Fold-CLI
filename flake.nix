{
  description = "FOLD, a keyboard-first terminal file manager";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
    in
    {
      packages = forAllSystems (system:
        let
          pkgs = import nixpkgs { inherit system; };
          foldcli = pkgs.rustPlatform.buildRustPackage {
            pname = "foldcli";
            version = "0.1.2";
            src = self;
            cargoLock.lockFile = ./Cargo.lock;

            nativeBuildInputs = [ pkgs.makeWrapper ];
            postInstall = ''
              wrapProgram $out/bin/foldcli \
                --prefix PATH : ${pkgs.lib.makeBinPath [ pkgs.kdePackages.ark pkgs.xdg-utils ]}
            '';

            meta = with pkgs.lib; {
              description = "Keyboard-first terminal file manager";
              homepage = "https://github.com/Neptuniumnet/Fold-CLI";
              license = licenses.gpl3Plus;
              mainProgram = "foldcli";
              platforms = [ "x86_64-linux" "aarch64-linux" ];
            };
          };
        in
        {
          default = foldcli;
          foldcli = foldcli;
        });

      apps = forAllSystems (system:
        let package = self.packages.${system}.default;
        in {
          default = {
            type = "app";
            program = "${package}/bin/foldcli";
          };
        });
    };
}
