" Git Keymaps (<leader>g)
let g:WhichKeyDesc_git = "<leader>g +git"

let g:WhichKeyDesc_git_annotate = "<leader>gB Git Blame Buffer"
nmap <leader>gB <Action>(Annotate)

let g:WhichKeyDesc_git_compare_selected = "<leader>gD Git Diff (origin)"
nmap <leader>gD <Action>(Compare.Selected)

let g:WhichKeyDesc_git_show_log = "<leader>gL Git Log (cwd)"
nmap <leader>gL <Action>(Vcs.Show.Log)

let g:WhichKeyDesc_git_stash = "<leader>gS Git Stash"
nmap <leader>gS <Action>(Git.Stash)

let g:WhichKeyDesc_git_show_history_for_block = "<leader>gb Git Blame Line"
nmap <leader>gb <Action>(Vcs.ShowHistoryForBlock)
vmap <leader>gb <Action>(Vcs.ShowHistoryForBlock)

let g:WhichKeyDesc_git_compare_last_version = "<leader>gd Git Diff (hunk)"
nmap <leader>gd <Action>(Compare.LastVersion)

let g:WhichKeyDesc_git_show_tabbed_file_history = "<leader>gf Git Current File History"
nmap <leader>gf <Action>(Vcs.ShowTabbedFileHistory)

" Hunk Keymaps (<leader>gh)
let g:WhichKeyDesc_git_hunks = "<leader>gh +hunks"

let g:WhichKeyDesc_git_hunks_show_diff_changed_lines = "<leader>ghd Diff this"
nmap <leader>ghd <Action>(Vcs.ShowDiffChangedLines)

let g:WhichKeyDesc_git_hunks_vcs_show_current_change_marker = "<leader>ghp Preview Hunk Inline"
nmap <leader>ghp <Action>(VcsShowCurrentChangeMarker)

let g:WhichKeyDesc_git_hunks_rollback_changed_lines = "<leader>ghr Reset Hunk"
nmap <leader>ghr <Action>(Vcs.RollbackChangedLines)

let g:WhichKeyDesc_git_unstash = "<leader>gu Git Unstash"
nmap <leader>gu <Action>(Git.Unstash)
