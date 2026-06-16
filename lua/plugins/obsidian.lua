-- obsidian.nvim config
-- Vault: ~/Nextcloud/NAS/Documents/Pete's Notes/
-- Uses fzf-lua as the finder backend (already installed)
-- Keymaps all live under <leader>o (Space+o)

require("obsidian").setup({
    workspaces = {
        {
            name = "personal",
            path = vim.fn.expand("~/Nextcloud/NAS/Documents/Pete's Notes/"),
        },
    },

    -- Use wikilinks [[like this]] to match Obsidian's format
    preferred_link_style = "wiki",

    -- fzf-lua as the picker backend (already installed)
    picker = {
        name = "fzf-lua",
    },

    -- New notes land in the same folder as the current file
    new_notes_location = "current_dir",

    -- Daily notes config
    daily_notes = {
        folder = "journals",
        date_format = "%Y-%m-%d",
        alias_format = "%B %-d, %Y",
        default_tags = { "daily" },
        template = nil, -- set to a template filename if you use templates
    },

    -- How new note filenames are generated from titles
    note_id_func = function(title)
        if title ~= nil and title ~= "" then
            return title:gsub(" ", "-"):gsub("[^A-Za-z0-9-]", ""):lower()
        end
        -- fallback: timestamp so blank-title notes are still meaningful
        return os.date "%Y-%m-%d_%H%M%S"
    end,

    -- Frontmatter written when a new note is created
    note_frontmatter_func = function(note)
        local out = { id = note.id, aliases = note.aliases, tags = note.tags }
        if note.metadata ~= nil and not vim.tbl_isempty(note.metadata) then
            for k, v in pairs(note.metadata) do
                out[k] = v
            end
        end
        return out
    end,

    -- render-markdown.nvim is already installed; let obsidian.nvim know
    ui = {
        enable = false, -- disable obsidian.nvim's own UI since render-markdown.nvim handles it
    },

    -- Follow [[wikilinks]] with Enter in normal mode
    follow_url_func = function(url)
        vim.fn.jobstart({ "xdg-open", url })
    end,

    -- Disable the default <CR> follow mapping here; we set it explicitly below
    -- so it is visible alongside the rest of the keymaps
    mappings = {},
})

-- Keymaps — all under <leader>o (Space+o)
local map = function(k, v, desc)
    vim.keymap.set("n", k, v, { noremap = true, silent = true, desc = desc })
end

-- Space o f — fuzzy search / open a note in the vault
map("<leader>of", "<cmd>ObsidianSearch<CR>", "obsidian: search notes")

-- Space o n — create a new note (prompts for title)
map("<leader>on", "<cmd>ObsidianNew<CR>", "obsidian: new note")

-- Space o b — show backlinks for the current note
map("<leader>ob", "<cmd>ObsidianBacklinks<CR>", "obsidian: backlinks")

-- Space o i — insert a [[wikilink]] to another note at cursor
map("<leader>oi", "<cmd>ObsidianLinkNew<CR>", "obsidian: insert link")

-- Space o d — open / create today's daily note
map("<leader>od", "<cmd>ObsidianToday<CR>", "obsidian: today's note")

-- Space o t — list tags in vault
map("<leader>ot", "<cmd>ObsidianTags<CR>", "obsidian: tags")

-- Space o e — extract selection to a new note (visual mode only)
-- Uses the first line of the selection as the note title automatically
vim.keymap.set("v", "<leader>oe", function()
    local start_row = vim.fn.line "v"
    local end_row = vim.fn.line "."
    if start_row > end_row then start_row, end_row = end_row, start_row end
    local first_line = vim.api.nvim_buf_get_lines(0, start_row - 1, start_row, false)[1] or ""
    first_line = first_line:match "^%s*(.-)%s*$" -- trim whitespace
    if first_line == "" then
        vim.cmd "ObsidianExtractNote"
    else
        vim.cmd("ObsidianExtractNote " .. first_line)
    end
end, { noremap = true, silent = true, desc = "obsidian: extract to note" })

-- Helper: extract [[wikilink]] text from under the cursor
local function get_link_under_cursor()
    local line = vim.api.nvim_get_current_line()
    local col = vim.api.nvim_win_get_cursor(0)[2] + 1 -- make 1-indexed
    for s, text, e in line:gmatch "()%[%[(.-)%]%]()" do
        if col >= s and col < e then
            return text:match "^(.-)%|" or text -- strip alias if [[note|alias]]
        end
    end
end

-- Helper: find the file path for a wikilink text
local function find_note_path(link_text)
    local vault = vim.fn.expand "~/Nextcloud/NAS/Documents/Pete's Notes/"
    local slug = link_text:gsub(" ", "-"):gsub("[^A-Za-z0-9-]", ""):lower()
    for _, name in ipairs { link_text, slug } do
        local hits = vim.fn.globpath(vault, "**/" .. name .. ".md", false, true)
        if #hits > 0 then return hits[1] end
    end
end

-- Space o p — peek at [[wikilink]] in a floating window
-- Press q or Escape inside the popup to close it
map("<leader>op", function()
    local link_text = get_link_under_cursor()
    if not link_text then
        vim.notify("No [[wikilink]] under cursor", vim.log.levels.WARN)
        return
    end
    local path = find_note_path(link_text)
    if not path then
        vim.notify("Note not found: " .. link_text, vim.log.levels.WARN)
        return
    end

    local lines = vim.fn.readfile(path)
    local width = math.floor(vim.o.columns * 0.65)
    local height = math.min(#lines + 2, math.floor(vim.o.lines * 0.65))
    local row = math.floor((vim.o.lines - height) / 2)
    local col = math.floor((vim.o.columns - width) / 2)

    local buf = vim.api.nvim_create_buf(false, true)
    vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
    vim.bo[buf].filetype = "markdown"
    vim.bo[buf].modifiable = false

    local win = vim.api.nvim_open_win(buf, true, {
        relative = "editor",
        width = width,
        height = height,
        row = row,
        col = col,
        style = "minimal",
        border = "rounded",
        title = "  " .. link_text .. "  ",
        title_pos = "center",
    })
    vim.wo[win].wrap = true

    local close = function() vim.api.nvim_win_close(win, true) end
    vim.keymap.set("n", "q",   close, { buffer = buf, nowait = true, silent = true })
    vim.keymap.set("n", "<Esc>", close, { buffer = buf, nowait = true, silent = true })
end, "obsidian: peek note")

-- Space o v — open [[wikilink]] in a vertical split beside current note
map("<leader>ov", function()
    local link_text = get_link_under_cursor()
    if not link_text then
        vim.notify("No [[wikilink]] under cursor", vim.log.levels.WARN)
        return
    end
    vim.cmd "ObsidianFollowLink vsplit"
end, "obsidian: open link in split")

-- gd / Enter — follow [[wikilink]] under cursor
-- ObsidianFollowLink opens the linked note in the current window
vim.keymap.set("n", "gd", function()
    -- fall back to built-in gd if not on a wikilink
    local ok = pcall(vim.cmd, "ObsidianFollowLink")
    if not ok then
        vim.cmd("normal! gd")
    end
end, { noremap = true, silent = true, desc = "follow link / goto definition" })

vim.keymap.set("n", "<CR>", function()
    -- Only hijack Enter when inside the vault
    local vault = vim.fn.expand("~/Nextcloud/NAS/Documents/Pete's Notes/")
    local bufpath = vim.fn.expand("%:p")
    if vim.startswith(bufpath, vault) then
        vim.cmd("ObsidianFollowLink")
    else
        vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<CR>", true, false, true), "n", false)
    end
end, { noremap = true, silent = true, desc = "follow obsidian link (vault only)" })
