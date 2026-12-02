{ pkgs, ... }:
let
        # Simple Scan needs NixOS' extra SANE drivers (airscan, hpaio).
        # Set the library path only for this program, not globally (it broke Vesktop's screen sharing).
        simple-scan-wrapped = pkgs.symlinkJoin {
                name = "simple-scan";
                paths = [ pkgs.simple-scan ];
                nativeBuildInputs = [ pkgs.makeWrapper ];
                postBuild = ''
                        wrapProgram $out/bin/simple-scan --set LD_LIBRARY_PATH /etc/sane-libs
                '';
        };
in
{
        home.packages = [ simple-scan-wrapped ];
}
