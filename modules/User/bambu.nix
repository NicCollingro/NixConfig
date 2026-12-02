{ pkgs, ... }:
let
  # Bambu's 3D view stays blank with NVIDIA's OpenGL → render via Mesa Zink (OpenGL on Vulkan, still on the RTX)
  bambu-wrapped = pkgs.symlinkJoin {
    name = "bambu-studio";
    paths = [ pkgs.bambu-studio ];
    nativeBuildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      wrapProgram $out/bin/bambu-studio \
        --set __GLX_VENDOR_LIBRARY_NAME mesa \
        --set __EGL_VENDOR_LIBRARY_FILENAMES /run/opengl-driver/share/glvnd/egl_vendor.d/50_mesa.json \
        --set MESA_LOADER_DRIVER_OVERRIDE zink \
        --set GALLIUM_DRIVER zink \
        --set WEBKIT_DISABLE_DMABUF_RENDERER 1
    '';
  };
in
{
  home.packages = [ bambu-wrapped ];
}
