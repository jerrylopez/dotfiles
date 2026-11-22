# |----------------------------------------------------------------
# | Paths
# |----------------------------------------------------------------

# Composer
export PATH="$HOME/.composer/vendor/bin:$PATH"

# Bin Scripts
export PATH="$HOME/.dotfiles/config/bin:$PATH"

# Homebrew
export PATH="/opt/homebrew/bin:$PATH"

# opencode
export PATH="$HOME/.opencode/bin:$PATH"

fpath=(/opt/homebrew/share/zsh/site-functions $fpath)

# |----------------------------------------------------------------
# | Variables
# |----------------------------------------------------------------

# The project folder that we can `c [tab]` to
export PROJECTS=/Volumes/CaseSensitive/Code

# The sibling folder that git worktrees are checked out into
export WORKTREES=/Volumes/CaseSensitive/Worktrees

export EDITOR='code'
