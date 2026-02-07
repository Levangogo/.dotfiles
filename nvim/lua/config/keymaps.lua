-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- 设置空格键为leader键（自定义快捷键的前缀）See `:help mapleader`
vim.g.mapleader = ' '
local keymap = vim.keymap

-- [[ Set up keymaps ]] See `:h vim.keymap.set()`, `:h mapping`, `:h keycodes`
-- 插入模式下按 fj 快速退出到普通模式
vim.keymap.set('i', 'fj', '<Esc>', {
    noremap = true, -- 避免映射被递归改写，保证快捷键行为稳定
    silent = true, -- 执行时不显示多余的提示信息
    desc = 'Insert mode: fj -> escape (normal mode)'
})

-- Map <A-j>, <A-k>, <A-h>, <A-l> to navigate between windows in any modes
-- vim.keymap.set 是 Neovim 定义快捷键的标准方式，参数格式：set(模式, 按键, 映射的操作, 可选配置)。
-- 模式说明：t= 终端模式，i= 插入模式，n= 普通模式；<A-h> 即 Alt+h，<C-w>h 是原生的 “切换到左侧窗口” 快捷键。
-- 终端 / 插入模式下的映射先通过 <C-\\><C-n> 切回普通模式，再执行窗口切换，保证快捷键在所有场景下生效。
keymap.set({ 't', 'i' }, '<A-h>', '<C-\\><C-n><C-w>h')
keymap.set({ 't', 'i' }, '<A-j>', '<C-\\><C-n><C-w>j')
keymap.set({ 't', 'i' }, '<A-k>', '<C-\\><C-n><C-w>k')
keymap.set({ 't', 'i' }, '<A-l>', '<C-\\><C-n><C-w>l')
keymap.set({ 'n' }, '<A-h>', '<C-w>h')
keymap.set({ 'n' }, '<A-j>', '<C-w>j')
keymap.set({ 'n' }, '<A-k>', '<C-w>k')
keymap.set({ 'n' }, '<A-l>', '<C-w>l')

-- Use <Esc> to exit terminal mode
keymap.set('t', '<Esc>', '<C-\\><C-n>')

-- 视觉模式移动行
keymap.set("v", "J", ":m '>+1<CR>gv=gv")
keymap.set("v", "K", ":m '<-2<CR>gv=gv")
-- 取消高亮
keymap.set("n", "<leader>nh", ":nohl<CR>")

local opts = { noremap = true, silent = true }
-- 分屏快捷
keymap.set("n", "<leader>sh", ":split<CR>", opts)    -- split horizen
keymap.set("n", "<leader>sv", ":vsplit<CR>", opts)   -- split vertical
keymap.set("n", "<leader>nh", ":new<CR>", opts)      -- new horizen
keymap.set("n", "<leader>nv", ":vnew<CR>", opts)     -- new vertical

-- 不同文件的快捷键
-- ===================== 仅保留：Markdown 预览快捷键 =====================
local function setup_run_keymaps()
  -- Markdown：普通模式按 r 预览（需安装 markdown-preview.nvim 插件）
  vim.api.nvim_create_autocmd("FileType", {
    pattern = "markdown",
    callback = function()
      keymap.set("n", "<leader>r", "<cmd>PeekClose<cr><cmd>PeekOpen<cr>", {
        buffer = true,  -- 只在markdown文件生效，不影响其他文件
        noremap = true, -- 禁止递归映射
        silent = true,  -- 不显示执行信息
        desc = "Preview Markdown file"
      })
    end,
  })
end

-- 执行快捷键配置函数
setup_run_keymaps()

