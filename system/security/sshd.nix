# NixOS module.
# The OpenSSH server on port 5445, with key login only.
# hosts/desktop, hosts/laptop and hosts/server import this module as a commented line.
{ authorizedKeys ? [], ... }:

{
  # Enable incoming ssh
  services.openssh = {
    enable = true;
    ports = [ 5445 ];
    #openFirewall = false;
    settings = {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "no";
    };
  };
  #users.users.nansus.openssh.authorizedKeys.keys = authorizedKeys;
}
