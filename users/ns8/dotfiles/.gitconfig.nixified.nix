{
  pkgs,
  confName,
}:
(pkgs.formats.ini {}).generate confName {
  user = {
    name = "ns8";
    email = "49iwastaken@gmail.com";
  };
  init = {
    defaultBranch = "main";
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
