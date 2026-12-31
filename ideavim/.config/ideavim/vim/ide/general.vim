" General Keymaps
if is_ide_intellij_idea
  let g:WhichKeyDesc_activate_terminal_tool_window = "<C-/> Terminal (Root Dir)"
  nmap <C-/> <Action>(ActivateTerminalToolWindow)
endif

if is_ide_datagrip
  let g:WhichKeyDesc_activate_database_output_tool_window = "<C-/> Database Output"
  nmap <C-/> <Action>(ActivateDatabase.OutputToolWindow)
endif

let g:WhichKeyDesc_hide_active_window = "<C-=> Close Active Window"
nmap <C-=> <Action>(HideActiveWindow)

let g:WhichKeyDesc_split_horizontally = "<leader>- Split Horizontally"
nmap <leader>- <c-w>s

let g:WhichKeyDesc_welcome_screen_plugins = "<leader>p Plugins"
nmap <leader>p <Action>(ShowPlugins)

let g:WhichKeyDesc_reload_idea_vim = "<leader>r Reload IdeaVim"
nmap <leader>r :source ~/.ideavimrc<CR>:echo "IdeaVim reloaded!"<CR>

let g:WhichKeyDesc_split_vertically = "<leader>| Split Vertically"
nmap <leader><bar> <c-w>v
