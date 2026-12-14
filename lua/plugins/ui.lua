-- Animated scrolling redraws the window many times a scroll, which the Herdr app's terminal shows
-- worst. Space u S turns it back on until NeoVim restarts.
return {
  { "folke/snacks.nvim", opts = { scroll = { enabled = false } } },
}
