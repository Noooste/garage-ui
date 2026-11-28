{
  config,
  lib,
  pkgs,
  ...
}:

let
  cfg = config.services.garage-ui;
  settingsFormat = pkgs.formats.yaml { };
  configFile = settingsFormat.generate "garage-ui.yaml" cfg.settings;
in
{
  options.services.garage-ui = {
    enable = lib.mkEnableOption "Garage UI, a web interface for Garage S3 storage";

    package = lib.mkOption {
      type = lib.types.package;
      description = "The garage-ui package to run.";
    };

    garageToml = lib.mkOption {
      type = lib.types.nullOr lib.types.str;
      default = null;
      example = "/etc/garage.toml";
      description = ''
        Path to Garage's garage.toml. garage-ui reads the S3 endpoint, admin
        endpoint, admin token and region from it, as lowest-priority defaults.
        A string on purpose, so the file (it holds the admin token) is read at
        runtime instead of being copied into the world-readable Nix store.
        The service runs as a dynamic user, so the file must be readable by it
        (the NixOS garage module's /etc/garage.toml is). The file must contain
        `[admin].admin_token`: if Garage gets its token from an environment
        file instead, leave this null and set the endpoints in
        {option}`settings` and the token in {option}`environmentFile`.
      '';
    };

    settings = lib.mkOption {
      type = settingsFormat.type;
      default = { };
      example = lib.literalExpression ''
        {
          server.port = 8080;
          server.root_url = "https://garage-ui.example.com";
          auth.admin.enabled = true;
        }
      '';
      description = ''
        garage-ui configuration, written to a YAML file. See config.example.yaml
        in the garage-ui repository for every key. This file lands in the
        world-readable Nix store: put secrets in {option}`environmentFile`
        instead, e.g. `GARAGE_UI_GARAGE_ADMIN_TOKEN` or
        `GARAGE_UI_AUTH_ADMIN_PASSWORD`.
      '';
    };

    environmentFile = lib.mkOption {
      type = lib.types.nullOr lib.types.path;
      default = null;
      example = "/run/secrets/garage-ui.env";
      description = ''
        File with `GARAGE_UI_*` environment variables, loaded by systemd.
        Environment variables override {option}`settings`.
      '';
    };
  };

  config = lib.mkIf cfg.enable {
    systemd.services.garage-ui = {
      description = "Garage UI";
      wantedBy = [ "multi-user.target" ];
      wants = [ "network-online.target" ];
      after = [ "network-online.target" ];

      # Keeps JWT sessions valid across restarts. An env var beats settings, so
      # it is only set when settings leaves the key alone.
      environment = lib.optionalAttrs (
        !(cfg.settings ? auth && cfg.settings.auth ? jwt_private_key_path)
      ) { GARAGE_UI_AUTH_JWT_PRIVATE_KEY_PATH = "/var/lib/garage-ui/jwt-key.pem"; };

      serviceConfig = {
        ExecStart = lib.escapeShellArgs (
          [
            (lib.getExe cfg.package)
            "-config"
            configFile
          ]
          ++ lib.optionals (cfg.garageToml != null) [
            "-garage-toml"
            cfg.garageToml
          ]
        );
        EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
        DynamicUser = true;
        StateDirectory = "garage-ui";
        WorkingDirectory = "/var/lib/garage-ui";
        Restart = "on-failure";

        NoNewPrivileges = true;
        PrivateTmp = true;
        PrivateDevices = true;
        ProtectSystem = "strict";
        ProtectHome = true;
        ProtectKernelTunables = true;
        ProtectKernelModules = true;
        ProtectControlGroups = true;
        RestrictAddressFamilies = [
          "AF_INET"
          "AF_INET6"
          "AF_UNIX"
        ];
        RestrictNamespaces = true;
        LockPersonality = true;
      };
    };
  };
}
