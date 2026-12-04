{ ... }:

{
  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "q-sw";
        email = "quentin.swiech@gmail.com";
      };
      init = {
        defaultBranch = "main";
      };
      pull = {
        rebase = true;
      };
      push = {
        autoSetupRemote = true;
      };
      core = {
        editor = "nvim";
      };
      worktree = {
        guessRemote = true;
      };
      alias = {
        clone-wt = ''!f() { url="$1"; dir="''${2:-$(basename "$url" .git)}"; mkdir -p "$dir" && cd "$dir" || return 1; git clone --bare "$url" .bare || return 1; echo "gitdir: ./.bare" > .git; git config remote.origin.fetch "+refs/heads/*:refs/remotes/origin/*"; git fetch origin; branch=$(git symbolic-ref --short HEAD 2>/dev/null || echo main); git worktree add "$branch" "$branch"; git -C "$branch" branch --set-upstream-to="origin/$branch" "$branch" 2>/dev/null; }; f'';
        init-wt = ''!f() { dir="''${1:-.}"; mkdir -p "$dir" && cd "$dir" || return 1; git init --bare -b main .bare || return 1; echo "gitdir: ./.bare" > .git; git worktree add --orphan -b main main; }; f'';
      };
    };
  };
}
