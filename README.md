<h1 id="top" align="center"> MacOS Dotfiles </h1>

![preview](./.screenshots/macos.png)

## Installation

1. Install [Homebrew](https://brew.sh). On Apple Silicon, add it to `PATH`
   (on Intel it is already there):

   ```bash
   eval "$(/opt/homebrew/bin/brew shellenv)"
   ```

2. Clone into your `$HOME` directory or `~`.

   ```bash
   git clone -b macos https://github.com/enrique-mendoza/dotfiles.git ~/dotfiles
   ```

   HTTPS needs no SSH key. To push later, switch the remote to SSH:

   ```bash
   git -C ~/dotfiles remote set-url origin git@github.com:enrique-mendoza/dotfiles.git
   ```

3. Install packages, then run the bootstrap script. It stows the dotfiles
   and sets up zsh, mise tools, SDKMAN and Java.

   ```bash
   cd ~/dotfiles
   brew bundle
   ./bootstrap-macos.sh
   ```

   The script does not stow `claude`, `gnupg` and `scripts`. Apps write to
   their folders, so stow them by hand with `--no-folding`. Create
   `~/.gnupg` first, or stow creates it without the 700 mode gpg needs:

   ```bash
   mkdir -m 700 ~/.gnupg
   stow -t "$HOME" --no-folding claude gnupg scripts
   ```
