{
  description = "BPM Build Environment";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs =
    {
      self,
      nixpkgs,
      ...
    }@inputs:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
      fhs = pkgs.buildFHSEnv {
        name = "bpm-tooling-env";
        targetPkgs =
          pkgs:
          (with pkgs; [
            cargo
            rustfmt
            rustc
          ]);
      };
    in
    {
      devShells.${system}.default = fhs.env;
    };
}
