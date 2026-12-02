{ pkgs, ... }:
let
  pname = "freecad";
  version = "1.1.4";

  # The official AppImage from FreeCAD's GitHub releases
  src = pkgs.fetchurl {
    url = "https://github.com/FreeCAD/FreeCAD/releases/download/${version}/FreeCAD_${version}-Linux-x86_64-py311.AppImage";
    hash = "sha256-9txrpnblrJalZevI1lcjL5TGFY6FtDUhQb0aRva0NDQ=";
  };

  # Unpacked copy, only used to take the desktop entry and icon from
  contents = pkgs.appimageTools.extract { inherit pname version src; };

  freecad-appimage = pkgs.appimageTools.wrapType2 {
    inherit pname version src;

    extraInstallCommands = ''
      install -Dm444 ${contents}/org.freecad.FreeCAD.desktop -t $out/share/applications
      substituteInPlace $out/share/applications/org.freecad.FreeCAD.desktop \
        --replace-fail "Exec=AppRun" "Exec=freecad"
      install -Dm444 ${contents}/org.freecad.FreeCAD.svg -t $out/share/icons/hicolor/scalable/apps
    '';
  };
in
{
  home.packages = [ freecad-appimage ];
}
