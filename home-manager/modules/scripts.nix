{ lib, ... }:
let
  # исходники лежат в ./scripts/<имя>
  scripts = [ "search.sh" "printall.sh" "youtube_search.sh" ];
in
{
  home.file = lib.listToAttrs (map (name:
    lib.nameValuePair "Scripts/${name}" {
      source = ../scripts/${name};
      executable = true;
    }
  ) scripts);
}