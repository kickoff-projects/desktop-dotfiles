{ ... }:

{
  # Limits for the systemd journal, on every machine. common/system.nix
  # imports this module. The journal keeps 50 MB in 5 files. The systemd
  # rate limit stays at its default of 10000 messages in 30 seconds per
  # service, so a crash loop keeps its log.
  services.journald.settings.Journal = {
    SystemMaxUse = "50M";
    SystemMaxFiles = 5;
  };
}
