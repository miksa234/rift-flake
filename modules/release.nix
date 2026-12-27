{
  lib,
  fetchurl,
  runCommand,
}:

let
  version = "0.9.5";
  archive = fetchurl {
    url = "https://github.com/acsandmann/rift/releases/download/v${version}/rift-app-universal-macos-${version}.tar.gz";
    hash = "sha256-vsg529u1zJghbqU3EmtLoRtZY3WU/ZP3EOLMFupdAZA=";
  };
in
runCommand "rift-${version}"
  {
    pname = "rift";
    inherit version;
    meta = {
      description = "Tiling window manager for macOS";
      homepage = "https://github.com/acsandmann/rift";
      license = lib.licenses.mit;
      mainProgram = "rift";
      platforms = lib.platforms.darwin;
    };
  }
  ''
    tar -xzf ${archive}
    mkdir -p "$out/Applications" "$out/bin" "$out/share/rift"
    mv Rift.app "$out/Applications/"
    mv rift-cli "$out/bin/"
    mv rift.default.toml "$out/share/rift/"
    ln -s ../Applications/Rift.app/Contents/MacOS/rift "$out/bin/rift"
    /usr/bin/codesign --verify --strict "$out/Applications/Rift.app"
  ''
