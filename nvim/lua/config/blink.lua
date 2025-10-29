-- Blink.cmp completion engine configuration
-- Maps your old cmp keybindings to Blink

return {
  keymap = {
    -- Preset keybindings (can be 'default', 'super-tab', 'enter')
    preset = 'default',
    -- Custom keybindings
  },
  appearance = {
    use_nvim_cmp_as_default = true,
  },
  sources = {
    default = { 'lsp', 'path', 'snippets', 'buffer' },
  },
}
