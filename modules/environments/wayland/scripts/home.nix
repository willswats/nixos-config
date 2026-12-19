{ host
, globals
, pkgs
, ...
}:

{
  systemd.user.services.ensureDirsExist =
    let
      directoriesToCreate = host.directoriesToCreate;
      drive = host.directories.drive;

      desktopHostName = globals.hostNames.desktop;
      hostname = "${pkgs.hostname}/bin/hostname";

      ensureDirsExist = pkgs.writeShellScript "ensureDirsExist.sh" ''
        mkdir -p ${directoriesToCreate}
        ln -sf ${drive}/DotsApps/FreeTube ~/.config/
        ln -sf ${drive}/DotsApps/YouTube\ Music ~/.config/

        host=$(${hostname})
        if [ "$host" = "${desktopHostName}" ]; then          
          ln -sf ${drive}/DotsGames/PCSX2/ ~/.config/
          ln -sf ${drive}/DotsGames/rpcs3/ ~/.config/
          ln -sf ${drive}/DotsGames/yuzu/ ~/.local/share/
        fi
      '';
    in
    {
      Install = {
        WantedBy = [ "default.target" ];
      };

      Service = {
        Type = "oneshot";
        ExecStart = ensureDirsExist.outPath;
        Environment = "PATH=${pkgs.git}/bin:${pkgs.coreutils}/bin:$PATH";
      };

      Unit = {
        Description = "Ensure certain directories exist";
      };
    };
}
