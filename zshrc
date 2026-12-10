. ~/.zsh/aliases.zsh
. ~/.zsh/config.zsh
. ~/.zsh/commands.zsh
. ~/.zsh/colors.zsh
. ~/.zsh/paths.zsh
. ~/.zsh/env.zsh

[ -f ~/.zshrc.local ] && source ~/.zshrc.local

export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"
plugins=(git)

source $ZSH/oh-my-zsh.sh

export LC_ALL=en_US.UTF-8
export LANG=en_US.UTF-8

export CLICOLOR=1
export TERM=xterm-256color

# add openssl@1.1, zlib, libffi, and readline to build flags
export PATH="$(brew --prefix)/opt/openssl@1.1/bin:$PATH"
export LDFLAGS="-L$(brew --prefix)/opt/zlib/lib:$(brew --prefix)/opt/readline/lib:$(brew --prefix)/opt/openssl@1.1/lib:$(brew --prefix)/opt/libffi/lib:$(brew --prefix)/opt/mysql-client@5.7/lib:$(brew --prefix)/opt/libpq/lib"
export CPPFLAGS="-I$(brew --prefix)/opt/zlib/include:$(brew --prefix)/opt/readline/include:$(brew --prefix)/opt/openssl@1.1/include:$(brew --prefix)/opt/libffi/include:$(brew --prefix)/opt/mysql-client@5.7/include:$(brew --prefix)/opt/libpq/include"
export PKG_CONFIG_PATH="$(brew --prefix)/opt/zlib/lib/pkgconfig:$(brew --prefix)/opt/openssl@1.1/lib/pkgconfig:$(brew --prefix)/opt/libffi/lib/pkgconfig:$(brew --prefix)/opt/readline/lib/pkgconfig:$(brew --prefix)/opt/mysql-client@5.7/lib/pkgconfig:$(brew --prefix)/opt/libpq/lib/pkgconfig:$PKG_CONFIG_PATH"
export RUBY_CONFIGURE_OPTS="--with-openssl-dir=$(brew --prefix openssl@1.1) --with-readline-dir=$(brew --prefix readline)"

export PATH="$HOME/.rbenv/bin:$PATH"
export PATH="$HOME/.rbenv/shims:$PATH"

export PATH="$HOME/.node/bin:$PATH"
export PATH=~/.yarn/bin:$PATH

plugins+=(zsh-completions)
autoload -U compinit && compinit

source ~/.nvm/nvm.sh
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

eval "$(mise activate zsh)"

export PUPPETEER_SKIP_CHROMIUM_DOWNLOAD=true
export PUPPETEER_EXECUTABLE_PATH=`which chromium`

eval "$(pyenv init -)"
eval "$(rbenv init -)"
export PATH="/opt/homebrew/opt/libpq/bin:$PATH"

# bun completions
[ -s "/Users/dvalchanov/.bun/_bun" ] && source "/Users/dvalchanov/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
# export PATH="/opt/homebrew/opt/postgresql@15/bin:$PATH"
export PATH="/opt/homebrew/opt/postgresql@16/bin:$PATH"

# Go
export GOPATH=$HOME/go
export PATH=$GOPATH/bin:$PATH
export PATH="$HOME/.local/bin:$PATH"
