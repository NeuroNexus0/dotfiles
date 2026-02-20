require("toggleterm").setup({
  size = 15,
  open_mapping = [[<C-t>]],
  direction = "horizontal",
  shade_terminals = true,
  shading_factor = 2,
  start_in_insert = true,
  persist_size = true,
  close_on_exit = true,
  
  -- Auto cd to current file's directory
  on_open = function(term)
    -- Get the directory of the current file
    local current_file = vim.fn.expand('%:p:h')
    
    -- Only change directory if we have a valid file path
    if current_file ~= '' and vim.fn.isdirectory(current_file) == 1 then
      -- Send cd command to terminal
      vim.cmd('startinsert')
      vim.api.nvim_chan_send(term.job_id, 'cd "' .. current_file .. '"\n')
      vim.api.nvim_chan_send(term.job_id, 'clear\n')
    end
  end,
})
