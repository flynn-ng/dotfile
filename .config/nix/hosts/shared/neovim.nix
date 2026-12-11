{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    # LSP Servers
    lua-language-server
    typescript-language-server
    docker-language-server
    typescript
    gopls
    rust-analyzer

    stylua
    selene

    # Formatters
    prettierd
    nixpkgs-fmt
    gofumpt

    # Linters
    eslint_d
    sqruff

    # SQL Tools
    sqls

    # Debug Adapters
    vscode-js-debug

    # Runtime dependencies
    nodejs

    cargo

    tree-sitter

  ];
}
