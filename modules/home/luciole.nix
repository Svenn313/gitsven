{ inputs, ... }:
{
  imports = [ inputs.luciole.homeModules.default ];

  programs.luciole.settings = {
    browser = {
      view_mode   = "grid";
      show_hidden = false;
    };
  };
}
