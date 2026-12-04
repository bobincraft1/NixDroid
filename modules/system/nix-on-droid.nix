{ config, lib, pkgs, ... }:

{
  android-integration = {
    am.enable = true;
    termux-open.enable = true;
    termux-reload-settings.enable = true;
    termux-setup-storage.enable = true;
    termux-wake-lock.enable = true;
      
  };
  
    terminal.font = "${pkgs.nerdfonts.override { fonts = [ "JetBrainsMono" ]; }}/share/fonts/truetype/NerdFonts/JetBrainsMonoNerdFont-Regular.ttf";
    user.shell = "${pkgs.fish}/bin/fish";
    #starship preset "presetName" -o ~/.config/starship.toml
  
  environment.etcBackupExtension = ".bak";
  
    
  
  

  
  
  system.stateVersion = "24.05";
  environment.motd = null;

  
  
  nix.extraOptions = ''
    experimental-features = nix-command flakes
  '';
  time.timeZone = "Africa/Lusaka";
}
