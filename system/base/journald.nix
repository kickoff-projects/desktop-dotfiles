# NixOS module.
# Limits for the systemd journal. common/system.nix and hosts/server import this module.
{ ... }:

{
  # The journal keeps 50 MB in 5 files. The rate limit stays at its default of
  # 10000 messages in 30 seconds per service, so a crash loop keeps its log.
  services.journald.settings.Journal = {
    SystemMaxUse = "50M";
    SystemMaxFiles = 5;
  };
}
