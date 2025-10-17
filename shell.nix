# shell.nix
let
  sources = import ./nix/sources.nix;
  pkgs = import sources.nixpkgs { };

in
pkgs.mkShell {
  name = "my-dev-shell";

  coreBuildInputs = with pkgs; [
    python312
  ];

  pythonInputs = with pkgs; with pkgs.python312Packages; [
        django
  ];

  buildInputs = coreBuildInputs ++ pythonInputs;
  
  shellHook = ''
   
  '';
}
