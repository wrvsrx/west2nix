{
  buildPythonApplication,
  lib,
  flit-core,
  tomlkit,
  pyyaml,
  west,
  nix-prefetch-git,
}:
let
  pyproject = lib.importTOML ./pyproject.toml;
in
buildPythonApplication {
  pname = "west2nix";
  inherit (pyproject.project) version;

  pyproject = true;

  src = ./.;

  makeWrapperArgs = [
    "--prefix"
    "PATH"
    ":"
    "${nix-prefetch-git}/bin"
  ];

  build-system = [ flit-core ];

  dependencies = [
    tomlkit
    pyyaml
    west
  ];
}
