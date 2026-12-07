{ pkgs,  ... }:

{
  programs.neovim =
    let
      toLua = str: "lua << EOF\n${str}\nEOF\n";
      toLuaFile = file: "lua << EOF\n${builtins.readFile file}\nEOF\n";
    in
    {
      enable = true;
      viAlias = true;
      vimAlias = true;
      vimdiffAlias = true;

      extraPackages = with pkgs; [
        luajitPackages.lua-lsp
        nodePackages."@astrojs/language-server"
        xclip
        wl-clipboard
      ];


      plugins = with pkgs.vimPlugins; [

        {
          plugin = nvim-lspconfig;
          config = toLuaFile ./nvim/plugin/lsp.lua;
        }
        {
          plugin = none-ls-nvim;
          config = toLuaFile ./nvim/plugin/none-ls.lua;
        }
        {
          plugin = lualine-nvim;
          config = toLuaFile ./nvim/plugin/lualine.lua;
        }
        plenary-nvim
        nvim-web-devicons
        gen-nvim
        neodev-nvim
        limelight-vim
        {
          plugin = goyo-vim;
          config = toLuaFile ./nvim/plugin/goyo.lua;
        }

        {
          plugin = (nvim-treesitter.withPlugins (p: [
            p.tree-sitter-nix
            p.tree-sitter-svelte
            p.tree-sitter-css
            p.tree-sitter-astro
            p.tree-sitter-typescript
            p.tree-sitter-ocaml
            p.tree-sitter-vim
            p.tree-sitter-markdown
            p.tree-sitter-bash
            p.tree-sitter-lua
            p.tree-sitter-rust
            p.tree-sitter-python
            p.tree-sitter-json
          ]));
          config = toLuaFile ./nvim/plugin/treesitter.lua;
        }

        {
          plugin = comment-nvim;
          config = toLua "require(\"Comment\").setup()";
        }

        {
          plugin = gruvbox-nvim;
          config = "colorscheme gruvbox";
        }

        {
          plugin = nvim-cmp;
          config = toLuaFile ./nvim/plugin/cmp.lua;
        }
        cmp-nvim-lsp
        telescope-fzf-native-nvim
        telescope-undo-nvim
        telescope-file-browser-nvim
        telescope-symbols-nvim
        telescope-github-nvim
        telescope-ui-select-nvim

        {
          plugin = telescope-nvim;
          config = toLuaFile ./nvim/plugin/telescope.lua;
        }


        {
          plugin = project-nvim;
          config = toLua ''
            require("project_nvim").setup({
              -- Disable LSP detection to avoid the deprecated function call
              detection_methods = { "pattern" },
              patterns = { ".git", "_darcs", ".hg", ".bzr", ".svn", "Makefile", "package.json" },
            })
          '';
        }
        vim-nix

        # Keeps a folder per brain in step with it. It runs `brain vault`,
        # from `bun add -g @rizom/brain`. Add a brain as another vault.
        {
          plugin = pkgs.vimUtils.buildVimPlugin {
            pname = "rizom-brain.nvim";
            version = "0.7.0";
            src = pkgs.fetchFromGitHub {
              owner = "rizom-ai";
              repo = "rizom-brain.nvim";
              rev = "v0.7.0";
              hash = "sha256-tBCESl7uGDBL73qf/c/Y1ljgj1gRz88p9ofxqAv12BI=";
            };
          };
          config = toLua ''
            require("rizom-brain").setup({
              vaults = {
                { folder = "~/brains/yeehaa", address = "yeehaa.io" },
              },
              cmd = { vim.fn.expand("~/.bun/bin/brain") },
            })
          '';
        }
      ];

      extraLuaConfig = ''
      ${builtins.readFile ./nvim/options.lua}
      ${builtins.readFile ./nvim/mappings.lua}
      '';
    };
  }
