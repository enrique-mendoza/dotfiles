" See: https://plugins.jetbrains.com/plugin/21796-harpooner
if exists('g:Harpooner')
  let g:WhichKeyDesc_harpoon_open_file0 = "<leader>1 Harpoon to File 1"
  nmap <leader>1 <Action>(HarpoonerOpenFile0)

  let g:WhichKeyDesc_harpoon_open_file1 = "<leader>2 Harpoon to File 2"
  nmap <leader>2 <Action>(HarpoonerOpenFile1)

  let g:WhichKeyDesc_harpoon_open_file2 = "<leader>3 Harpoon to File 3"
  nmap <leader>3 <Action>(HarpoonerOpenFile2)

  let g:WhichKeyDesc_harpoon_open_file3 = "<leader>4 Harpoon to File 4"
  nmap <leader>4 <Action>(HarpoonerOpenFile3)

  let g:WhichKeyDesc_harpoon_open_file4 = "<leader>5 Harpoon to File 5"
  nmap <leader>5 <Action>(HarpoonerOpenFile4)

  let g:WhichKeyDesc_harpoon_open_file5 = "<leader>6 Harpoon to File 6"
  nmap <leader>6 <Action>(HarpoonerOpenFile5)

  let g:WhichKeyDesc_harpoon_open_file6 = "<leader>7 Harpoon to File 7"
  nmap <leader>7 <Action>(HarpoonerOpenFile6)

  let g:WhichKeyDesc_harpoon_open_file7 = "<leader>8 Harpoon to File 8"
  nmap <leader>8 <Action>(HarpoonerOpenFile7)

  let g:WhichKeyDesc_harpoon_open_file8 = "<leader>9 Harpoon to File 9"
  nmap <leader>9 <Action>(HarpoonerOpenFile8)

  let g:WhichKeyDesc_harpoon_toggle_file = "<leader>H Harpoon File"
  nmap <leader>H <Action>(HarpoonerToggleFile)

  let g:WhichKeyDesc_harpoon_toggle_menu = "<leader>h Harpoon Quick Menu"
  nmap <leader>h <Action>(HarpoonerToggleMenu)

  let g:WhichKeyDesc_harpoon_reset = "gH Harpoon Clear Menu"
  nmap gH <Action>(HarpoonerClearMenu)
endif
