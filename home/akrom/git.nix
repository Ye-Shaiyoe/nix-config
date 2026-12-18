{ ... }:

{
  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "Yusuf Akram";
        email = "akrommuhammadyusuf@gmail.com";
      };
      init.defaultBranch = "main";
    };
  };
}
