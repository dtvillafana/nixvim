{ pkgs, ... }:
{
  extraPlugins = [
    (pkgs.vimUtils.buildVimPlugin {
      name = "presenting";
      src = pkgs.fetchFromGitHub {
        owner = "sotte";
        repo = "presenting.nvim";
        rev = "1b3cbf2ad1b1684a80f42bee368f2f1848aef6d3";
        hash = "sha256-7axVpL0rKMjn0tpV8dKUagROTxLUgM138aszmLXhWsg=";
      };
    })
  ];
  extraConfigLua = ''
    require('presenting').setup({
        options = {
            width = 100,
        },
        configure_slide_buffer = function(buf) vim.api.nvim_buf_set_option(buf, 'filetype', 'org'); vim.api.nvim_buf_set_option(buf, 'foldlevel', 99) end,
    })
  '';

  keymaps = [
    {
      mode = "n";
      key = "<leader>pr";
      action = "<CMD>lua require('presenting').toggle()<CR>";
      options = {
        noremap = true;
        silent = true;
      };
    }
  ];
}
