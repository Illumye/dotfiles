# dotfiles

Configuration de mon poste Arch Linux, organisée en paquets pour
[GNU Stow](https://www.gnu.org/software/stow/).

## Installation

```sh
git clone --recurse-submodules https://github.com/Illumye/dotfiles.git ~/dotfiles
cd ~/dotfiles
stow bash zsh git config tmux
```

Chaque dossier est un paquet qui reproduit l'arborescence de `$HOME` : `stow zsh`
crée `~/.zshrc`, `~/.zshenv` et `~/.zsh` sous forme de liens vers le dépôt.

## Paquets

| Paquet | Contenu |
| :--- | :--- |
| `bash` | `.bashrc`, `.profile` |
| `zsh` | `.zshrc`, `.zshenv`, `.zprofile`, plugins autosuggestions et syntax-highlighting (sous-modules) |
| `git` | Configuration git et identité GitHub |
| `config` | btop, fastfetch, htop, lazygit, lsd, micro, Neovim (LazyVim), Starship, Tilix |
| `tmux` | `.tmux.conf` |

## Fichiers gardés en local

Ils ne sont pas versionnés et sont à recréer sur une nouvelle machine :

- `ssh/.ssh/config` : hôtes et identifiants SSH ;
- `git/.gitconfig-gitlab` : identité pour le GitLab de l'université, chargée par
  `includeIf` dans `.gitconfig`.

Mettre à jour les plugins zsh : `git submodule update --remote`.
