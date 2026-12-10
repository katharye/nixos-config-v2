{ ... }:
{
  # FOR FIRST REBUILD, AFTER USE KERNEL (mySystem.gaming.eac.enable = false)
  nix.settings = {
    substituters = [ "https://cache.lantian.pub/lantian" ];
    trusted-public-keys = [ "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ=" ];
  };


}