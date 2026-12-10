brew install neovim ripgrep tree-sitter-cli dotnet@10

printf '%s\n' \
  'export DOTNET_ROOT="$(brew --prefix dotnet@10)/libexec"' \
  'export PATH="$DOTNET_ROOT:$HOME/.dotnet/tools:$PATH"' >> ~/.zshrc
source ~/.zshrc

dotnet tool install --global fsautocomplete # --version 0.87.0
dotnet tool install --global fantomas # --version 7.0.5

nvim '+TSInstallAll'
