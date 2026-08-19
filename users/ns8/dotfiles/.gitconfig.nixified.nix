{
  pkgs,
  confName,
}:
(pkgs.formats.ini {}).generate confName {
  user = {
    name = "ns8";
    email = "49iwastaken@gmail.com";
  };
  core = {
    pager = "${pkgs.delta}/bin/delta";
  };
  interactive = {
    diffFilter = "${pkgs.delta}/bin/delta --color-only";
  };
  delta = {
    navigate = true;
    dark = true;
    line-numbers = true;
  };
}
