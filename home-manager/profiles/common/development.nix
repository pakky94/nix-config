{ pkgs, ... }:
let
  dotnetPkg =
    (with pkgs.dotnetCorePackages; combinePackages [
     sdk_8_0
     sdk_9_0
     sdk_10_0
     runtime_10_0
    ]);
in
{
  config.home.packages = with pkgs; [
    atac
    #bun
    cargo
    cmake
    csharp-ls
    # dotenvx
    elixir
    entr
    gcc
    gh
    go

    jaq
    jq
    gnumake
    nodejs
    pi-coding-agent
    ruby
    unzip
    uv

    jetbrains-toolbox
    dotnetPkg
  ];

  config.home.sessionVariables = {
    DOTNET_ROOT = "${dotnetPkg}/share/dotnet";
    DOTNET_HOST_PATH = "${dotnetPkg}/share/dotnet";
    DOTNET_ROOT_X64="$DOTNET_ROOT";
  };

  config.home.sessionPath = [
    "$HOME/.dotnet/tools"
  ];
}
