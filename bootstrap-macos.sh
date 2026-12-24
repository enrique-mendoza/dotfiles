#!/usr/bin/env bash
# Stow dotfiles and set up zsh, mise tools, SDKMAN and Java on a fresh Mac.
# Run after `brew bundle`. Works from any folder.
# To skip a step, comment out its `step` line in main.
set -euo pipefail

# ----------------------------------------------------
# Config
# ----------------------------------------------------
# Oh My Zsh sets this only inside zsh; the plugin and theme steps need it.
ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"

# Only plugins that don't ship with Oh My Zsh (mise does).
# Each repo is cloned into $ZSH_CUSTOM/plugins/<repo name>.
PLUGINS=(
  https://github.com/Aloxaf/fzf-tab
  https://github.com/jeffreytse/zsh-vi-mode
  https://github.com/zsh-users/zsh-autosuggestions
  https://github.com/zsh-users/zsh-history-substring-search
  https://github.com/zsh-users/zsh-syntax-highlighting
)

# The folder this script is in, so a clone anywhere stows its own files.
DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# Packages in $DOTFILES to link into $HOME.
STOW_PACKAGES=(
  aerospace bat btop delta eza fastfetch gh git ideavim kitty lazydocker
  lazygit mise nb resterm tmux tuicr yazi zsh
)

JAVA_VERSIONS=(8 11 17 21)
JAVA_DEFAULT=21

# Catppuccin Mocha, as 24-bit colors: https://catppuccin.com/palette
SKY='\033[1;38;2;137;220;235m'      # #89dceb, bold
RED='\033[1;38;2;243;139;168m'      # #f38ba8, bold
GREEN='\033[1;38;2;166;227;161m'    # #a6e3a1, bold
OVERLAY1='\033[38;2;127;132;156m'   # #7f849c
RESET='\033[0m'

die() {
  printf "${RED}error:${RESET} %s\n" "$*" >&2
  exit 1
}

# For work a step finds already done.
skip() {
  printf "${OVERLAY1}    skip: %s${RESET}\n" "$*"
}

# ----------------------------------------------------
# Steps
# ----------------------------------------------------
# Check up front, so a missing prerequisite fails before any change.
preflight() {
  [[ "$(uname)" == Darwin ]] || die "This script runs only on macOS."
  # SDKMAN's scripts need bash 4+; macOS's /bin/bash is 3.2.
  # Intel Homebrew is in /usr/local/bin, already in PATH; Apple Silicon's is not.
  ((BASH_VERSINFO[0] >= 4)) || die "Needs bash 4+, found $BASH_VERSION. Run 'brew bundle' in $DOTFILES. On Apple Silicon, also run 'eval \"\$(/opt/homebrew/bin/brew shellenv)\"'. Then rerun."
  command -v stow >/dev/null || die "stow not found. Run 'brew bundle' in $DOTFILES first."
}

stow_packages() {
  # Already-linked files are left alone; a real file in the way stops stow.
  # -t: stow links into the parent of $DOTFILES by default, not $HOME.
  stow -t "$HOME" "${STOW_PACKAGES[@]}"
}

install_oh_my_zsh() {
  # Check a file, not the folder, to catch a half-finished install:
  # the installer refuses to run when the folder already exists.
  if [[ -f "$HOME/.oh-my-zsh/oh-my-zsh.sh" ]]; then
    skip "Oh My Zsh already installed"
  else
    # The installer must not replace our .zshrc.
    [[ -L "$HOME/.zshrc" ]] || die "$HOME/.zshrc is not a symlink. Check the stow step."
    [[ -d "$HOME/.oh-my-zsh" ]] && die "$HOME/.oh-my-zsh is incomplete. Remove it and rerun."
    # Download first: set -e ignores a failed $(curl) passed as an argument.
    local installer
    installer="$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
    sh -c "$installer" "" --unattended --keep-zshrc
  fi
}

# Usage: clone <url> <dir>. Skips a dir that already exists.
clone() {
  if [[ -d "$2" ]]; then
    skip "${2##*/} already cloned"
  else
    git clone "$1" "$2"
  fi
}

install_plugins() {
  local url
  for url in "${PLUGINS[@]}"; do
    clone "$url" "$ZSH_CUSTOM/plugins/$(basename "$url")"
  done
}

install_theme() {
  # https://github.com/reobin/typewritten#oh-my-zsh
  local dir="$ZSH_CUSTOM/themes/typewritten"
  clone https://github.com/reobin/typewritten.git "$dir"
  # Always relink, so a rerun repairs a half-finished install.
  ln -sf "$dir/typewritten.zsh-theme" "$ZSH_CUSTOM/themes/typewritten.zsh-theme"
  ln -sf "$dir/async.zsh" "$ZSH_CUSTOM/themes/async"
}

install_mise_tools() {
  # Checked here, not in preflight, so skipping this step skips the checks too.
  command -v mise >/dev/null || die "mise not found. Run 'brew bundle' in $DOTFILES first."
  [[ -e "$HOME/.config/mise/config.toml" ]] || die "mise config not found. Check the stow step."
  # Installs every tool in ~/.config/mise/config.toml.
  mise install
}

install_sdkman() {
  # rcupdate=false: .zshrc already loads SDKMAN, so the installer
  # must not append to it (it is a symlink into dotfiles).
  # Check a file, not the folder, to catch a half-finished install:
  # the installer exits without changes when the folder already exists.
  if [[ -f "$HOME/.sdkman/bin/sdkman-init.sh" ]]; then
    skip "SDKMAN already installed"
  else
    [[ -d "$HOME/.sdkman" ]] && die "$HOME/.sdkman is incomplete. Remove it and rerun."
    # Download first, so a cut-off download never runs half a script.
    local installer
    installer="$(curl -fsSL "https://get.sdkman.io?rcupdate=false")"
    bash -c "$installer"
  fi
}

install_java() {
  # Check before any download, not after up to 4 JDKs.
  [[ " ${JAVA_VERSIONS[*]} " == *" $JAVA_DEFAULT "* ]] || die "JAVA_DEFAULT=$JAVA_DEFAULT is not in JAVA_VERSIONS."
  # SDKMAN's scripts use unset variables and fail under set -eu,
  # and pipefail could fail a call on an internal pipe,
  # so check each sdk call by hand instead.
  set +euo pipefail
  source "$HOME/.sdkman/bin/sdkman-init.sh" || die "Failed to load SDKMAN."

  local dir="$HOME/.sdkman/candidates/java" list="" v id installed
  for v in "${JAVA_VERSIONS[@]}"; do
    # Skip a major version when any Corretto of it is installed:
    # this is a one-time setup, not an updater.
    installed=("$dir/$v".*-amzn)
    if [[ -d "${installed[0]}" ]]; then
      skip "Java $v already installed (${installed[0]##*/})"
      continue
    fi
    # Fetch the list once, and only when something needs installing.
    # PAGER=cat: SDKMAN pipes the list through $PAGER, which may wait for a terminal.
    if [[ -z "$list" ]]; then
      list="$(PAGER=cat sdk list java)" || die "'sdk list java' failed."
    fi
    # The list puts the newest first; the identifier is the last column,
    # e.g. 21.0.13.1.2-amzn.
    id="$(awk -F'|' -v v="$v" '{gsub(/ /,"",$NF)} $NF ~ "^"v"\\..*-amzn$" {print $NF; exit}' <<<"$list")"
    # An empty id would make SDKMAN install its default vendor instead.
    [[ -n "$id" ]] || die "No Corretto $v found in 'sdk list java'."
    # Answer "n" to "set as default?". With sdkman_auto_answer=true
    # SDKMAN skips the prompt and switches the default anyway;
    # 'sdk default' below sets it back either way.
    sdk install java "$id" <<<n || die "Failed to install java $id."
  done
  # Leave the default alone when it is already a Corretto $JAVA_DEFAULT;
  # otherwise use the newest installed one.
  local current
  current="$(readlink "$dir/current")"
  if [[ "${current##*/}" != "$JAVA_DEFAULT".*-amzn ]]; then
    # sort -V: a glob sorts as text, putting 21.0.9 after 21.0.13.
    id="$(printf '%s\n' "$dir/$JAVA_DEFAULT".*-amzn | sort -V | tail -1)"
    id="${id##*/}"
    sdk default java "$id" || die "Failed to set java $id as default."
  else
    skip "default Java is already ${current##*/}"
  fi
  set -euo pipefail
}

step() {
  printf "\n${SKY}==> %s${RESET}\n" "$*"
}

banner() {
  printf "\n${SKY}"
  cat <<'EOF'
██████╗  ██████╗ ████████╗███████╗██╗██╗     ███████╗███████╗
██╔══██╗██╔═══██╗╚══██╔══╝██╔════╝██║██║     ██╔════╝██╔════╝
██║  ██║██║   ██║   ██║   █████╗  ██║██║     █████╗  ███████╗
██║  ██║██║   ██║   ██║   ██╔══╝  ██║██║     ██╔══╝  ╚════██║
██████╔╝╚██████╔╝   ██║   ██║     ██║███████╗███████╗███████║
╚═════╝  ╚═════╝    ╚═╝   ╚═╝     ╚═╝╚══════╝╚══════╝╚══════╝
EOF
  printf "${RESET}"
}

main() {
  banner
  # Every step runs from $DOTFILES: stow reads .stowrc (which ignores
  # .remember folders) from the current folder. Your shell's folder is unchanged.
  cd "$DOTFILES"
  step "Checking prerequisites"; preflight
  step "Linking dotfiles"; stow_packages
  step "Installing Oh My Zsh"; install_oh_my_zsh
  step "Installing zsh plugins"; install_plugins
  step "Installing typewritten theme"; install_theme
  step "Installing mise tools"; install_mise_tools
  step "Installing SDKMAN"; install_sdkman
  step "Installing Java (Corretto)"; install_java
  printf "\n${GREEN}==> Done.${RESET} Open a new terminal to load the new config.\n"
}

main
