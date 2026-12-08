{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";

  outputs = { nixpkgs, ... }: {
    nixosConfigurations.Vespasian = nixpkgs.lib.nixosSystem {
      modules = [ ./system/nixos ];
    };
  };
}
