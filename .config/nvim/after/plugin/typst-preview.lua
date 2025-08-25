print(">>> typst-preview.lua loaded!")


require 'typst-preview'.setup {
  -- Setting this true will enable logging debug information to
  -- `vim.fn.stdpath 'data' .. '/typst-preview/log.txt'`
  debug = true,

  -- Custom format string to open the output link provided with %s
  -- open_cmd = 'google-chrome-stable %s -P typst-preview --class typst-preview',
--open_cmd = 'echo %s',
-- open_cmd = '/etc/profiles/per-user/eskilrl/bin/google-chrome-stable --new-window "%s"',
--open_cmd = {
--    "/run/current-system/sw/bin/google-chrome", -- or google-chrome-stable
--    "--new-window",
--    "%s", -- This gets replaced with the preview URL by the plugin
--  },

--open_cmd = 'echo hi',
open_cmd = { "notify-send", "Opening Typst Preview at %s" },
  -- Custom port to open the preview server. Default is random.
  -- Example: port = 8000
  port = 8000,

  -- Setting this to 'always' will invert black and white in the preview
  -- Setting this to 'auto' will invert depending if the browser has enable
  -- dark mode
  -- Setting this to '{"rest": "<option>","image": "<option>"}' will apply
  -- your choice of color inversion to images and everything else
  -- separately.
  invert_colors = 'never',

  -- Whether the preview will follow the cursor in the source file
  follow_cursor = true,

  -- Provide the path to binaries for dependencies.
  -- Setting this will skip the download of the binary by the plugin.
  -- Warning: Be aware that your version might be older than the one
  -- required.
  dependencies_bin = {
    ['tinymist'] = nil,
    ['websocat'] = nil
  },

  -- A list of extra arguments (or nil) to be passed to previewer.
  -- For example, extra_args = { "--input=ver=draft", "--ignore-system-fonts" }
  extra_args = nil,

  -- This function will be called to determine the root of the typst project
  get_root = function(path_of_main_file)
    local root = os.getenv 'TYPST_ROOT'
    if root then
      return root
    end
    return vim.fn.fnamemodify(path_of_main_file, ':p:h')
  end,

  -- This function will be called to determine the main file of the typst
  -- project.
  get_main_file = function(path_of_buffer)
    return path_of_buffer
  end,
}
