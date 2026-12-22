" Only load these DataGrip-specific mappings when running inside DataGrip
" itself (see is_ide_datagrip in options.vim).
if is_ide_datagrip
  " DataGrip Keymaps (<leader>d)
  let g:WhichKeyDesc_datagrip = "<leader>d +datagrip"

  let g:WhichKeyDesc_datagrip_database_view_properties_action = "<leader>dc Data Source Properties"
  nmap <leader>dc <Action>(DatabaseView.PropertiesAction)

  let g:WhichKeyDesc_datagrip_database_view_refresh = "<leader>dr Refresh"
  nmap <leader>dr <Action>(DatabaseView.Refresh)

  let g:WhichKeyDesc_datagrip_show_settings= "<leader>ds Settings"
  nmap <leader>ds <Action>(ShowSettings)

  " JDBC Keymaps (<leader>j)
  let g:WhichKeyDesc_jdbc = "<leader>j +jdbc"

  let g:WhichKeyDesc_jdbc_open_console_new = "<leader>jc New Console"
  nmap <leader>jc <Action>(Jdbc.OpenConsole.New)

  let g:WhichKeyDesc_jdbc_console_execute = "<leader>je Execute"
  nmap <leader>je <Action>(Console.Jdbc.Execute)
  vmap <leader>je <Action>(Console.Jdbc.Execute)

  let g:WhichKeyDesc_jdbc_console_browse_history = "<leader>jh Browse History"
  nmap <leader>jh <Action>(Console.Jdbc.BrowseHistory)
endif
