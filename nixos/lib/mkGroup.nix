lib:
{ path, parent ? null, description ? "Enable group", default ? false, items }:
{ config, ... }:
let
  toPath = lib.splitString ".";
  pathList = toPath path;                                                   # path = "mySystem.apps.someAppGroup" -> pathList = [ "mySystem" "apps" "someAppGroup" ];
  cfg = lib.getAttrFromPath pathList config;                                # cfg = config.mySystem.apps.someAppGroup             READING PATH (ONLY IF IT CREATED)

  mkFlag = default: description: lib.mkOption { 
    type = lib.types.bool;
    inherit default description;
  };

  groupDefault = 
    if parent == null then default
    else (lib.getAttrFromPath (toPath parent) config).enable;               # Строим путь до флага enable родителя и берём его значение
in
{
  options = lib.setAttrByPath pathList (                                    # options = mySystem.apps.someAppGroup     CREATING PATH
    { enable = mkFlag groupDefault description; }                           # options.mySystem.apps.someAppGroup = { enable = mkOption { ... };
    // lib.mapAttrs (name: item: {                                          # someApp = { enable = config.mySystem.apps.someAppGroup.enable };
      enable = mkFlag cfg.enable (item.description or "Enable ${name}");
    }) items                                                                # for ALL someApp
  );

  config = lib.mkMerge (lib.mapAttrsToList (name: item:                     # Merge ( [ Here be all someApps if enable with options 
    lib.mkIf cfg.${name}.enable (lib.mkMerge [                              # if someApp.enable merging
      { environment.systemPackages = item.packages or [ ]; }
      (item.config or { })
    ])
  ) items);
}