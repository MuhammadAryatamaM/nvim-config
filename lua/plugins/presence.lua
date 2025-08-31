return {
  "andweeb/presence.nvim",
  config = function()
    require("presence").setup({
      -- optional config
      enable_line_number = true,
      buttons = true,
      editing_text = "ꦏꦸꦭ ꦤ꧀ꦒꦺꦢꦶꦠ꧀ %s",
      file_explorer_text = "ꦏꦸꦭ ꦤ꧀ꦒ꧀ꦒꦺꦴꦭꦺꦏꦶ %s",
      reading_text = "ꦏꦸꦭ ꦩꦺꦴꦕꦺꦴ %s",
    })
  end,
}

