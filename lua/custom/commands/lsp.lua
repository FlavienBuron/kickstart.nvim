vim.api.nvim_create_user_command('LspRestart', function()
  local bufnr = vim.api.nvim_get_current_buf()
  local clients = vim.lsp.get_clients { bufnr = bufnr }

  for _, client in ipairs(clients) do
    local config = vim.deepcopy(client.config)
    local name = client.name

    vim.lsp.stop_client(client.id, true)

    vim.defer_fn(function()
      vim.lsp.start(config, { bufnr = bufnr })
      vim.notify('Restart requested: ' .. name)
    end, 500)
  end
end, {})
