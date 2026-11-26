typeset -U path

export STARSHIP_CONFIG="$HOME/.config/starship/starship.toml"
export GCC_COLORS='error=01;31:warning=01;35:note=01;36:caret=01;32:locus=01:quote=01'
export GEM_HOME="$HOME/gems"
export BUN_INSTALL="$HOME/.bun"
export PAC_PACMAN='yay'
export ANDROID_HOME='/opt/android-sdk'

path=(
  $HOME/.cargo/bin
  $BUN_INSTALL/bin
  $GEM_HOME/bin
  $HOME/.deno/bin
  $HOME/Odin
  $path
  $HOME/.local/bin
  $HOME/.spicetify
  $ANDROID_HOME/cmdline-tools/latest/bin
  $ANDROID_HOME/platform-tools
)
