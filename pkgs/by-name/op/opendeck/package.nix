{ stdenv, lib, appimageTools, fetchurl }:
let
  pname = "opendeck";
  version = "2.6.1";

  platformHash =
    if stdenv.hostPlatform.isx86_64 then
      "sha256:e12f0330d2a6349f8be702b94dc6839af33c10e04a5e0b86641ad6fd10959cd8"
    else if stdenv.hostPlatform.isAarch64 then
      "sha256:1940b52cb6af1505f75f6760ae5f6fbbb3a5a37860ae123f35241be5dcc48300"
    else
      throw "Unsupported architecture";

  platform =
    if stdenv.hostPlatform.isx86_64 then
      "amd64"
    else if stdenv.hostPlatform.isAarch64 then
      "aarch64"
    else
      throw "Unsupported architecture";

in
appimageTools.wrapType2 rec {
  inherit pname version;

  src = fetchurl {
    url = "https://github.com/nekename/OpenDeck/releases/download/v${version}/opendeck_${version}_${platform}.AppImage";
    sha256 = platformHash;
  };

  meta = {
    mainProgram = "opendeck";
    description = "Linux software for the Elgato Stream Deck with support for original Stream Deck plugins";
    homepage = "https://github.com/nekename/OpenDeck";
    license = lib.licenses.gpl3;
    maintainers = with lib.maintainers; [ taeruAlethea ];
    platforms = lib.platforms.x86_64 ++ lib.platforms.aarch64;
  };
}
