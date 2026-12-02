{pkgs, ...}:
{
  users.users.niccollingro = {
    isNormalUser = true;
    extraGroups = ["wheel" "scanner" "lp" "dialout"];
    description = "Nic Collingro";
    shell = pkgs.bash;
  };
}
