return {
  {
    '3rd/image.nvim',
    build = false,
    event = 'VeryLazy',
    opts = {
      processor = 'magick_cli',
      backend = 'kitty',
      integrations = {
        markdown = {
          enabled = true,
          clear_in_insert_mode = false,
          download_remote_images = true,
          only_render_image_at_cursor = false,
          filetypes = { 'markdown', 'vimwiki' },
        },
      },
      max_height_window_percentage = 50,
      window_overlap_clear_enabled = true,
      window_overlap_clear_ft_ignore = {
        'cmp_menu',
        'cmp_docs',
        'snacks_notif',
        'snacks_picker_list',
        'scrollview',
      },
      editor_only_render_when_focused = true,
      hijack_file_patterns = { '*.png', '*.jpg', '*.jpeg', '*.gif', '*.webp', '*.avif' },
    },
    keys = {
      {
        '<leader>ir',
        function()
          require('image').create_report()
        end,
        desc = 'Image report',
      },
      {
        '<leader>ic',
        function()
          for _, img in ipairs(require('image').get_images()) do
            img:clear(true)
          end
        end,
        desc = 'Clear images',
      },
    },
  },
}
