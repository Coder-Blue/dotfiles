# env.nu
#
# Installed by:
# version = "0.117.0"
#
# Previously, environment variables were typically configured in `env.nu`.
# In general, most configuration can and should be performed in `config.nu`
# or one of the autoload directories.
#
# This file is generated for backwards compatibility for now.
# It is loaded before config.nu and login.nu
#
# See https://www.nushell.sh/book/configuration.html
#
# Also see `help config env` for more options.
#
# You can remove these comments if you want or leave
# them for future reference.
$env.PATH = ($env.PATH | split row (char esep) | prepend ($env.HOME | path join '.spicetify'))

$env.PATH = ($env.PATH | prepend '/nix/var/nix/profiles/default/bin' | prepend $'($env.HOME)/.nix-profile/bin')
$env.NIX_SSL_CERT_FILE = '/etc/ssl/certs/ca-certificates.crt'
$env.NIX_PROFILES = $'/nix/var/nix/profiles/default ($env.HOME)/.nix-profile'
$env.NIX_REMOTE = 'daemon'
