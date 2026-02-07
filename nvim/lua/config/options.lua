-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
local opt = vim.opt
opt.spelllang = {} --关闭拼写检查
-- 行号
-- 查看:h vim.o | :help option-list | :h optionname | :h number来获得更进一步帮助
opt.number = ture
opt.relativenumber = true

-- 高亮光标所在行
opt.cursorline = true

-- 展示tab和空格的轨迹
opt.list = true

-- 至少保证光标上下有10行
opt.scrolloff = 10

-- 缩进
opt.tabstop = 4       --制表符宽度为4个字符
opt.shiftwidth = 4    --自动缩进的缩进为4
opt.expandtab = true  --制表符换为空格
opt.autoindent = true --新行继承上一行的自动缩进

-- 防止包裹字符
opt.wrap = false

-- 询问操作 如果由于未保存的改变使得操作失败询问是否保存 :help 'confirm'
opt.confirm = true

-- 启用鼠标
opt.mouse:append("a")

-- 默认新窗口右和下
opt.splitright = true
opt.splitbelow = true

-- 同步系统和neovim的剪贴板
-- See `:help 'clipboard'`
vim.api.nvim_create_autocmd('UIEnter', {
    callback = function()
        vim.o.clipboard = 'unnamedplus'
    end,
})

-- 搜索时忽略大小写 除非指定\C或者很多大写字母开头
opt.ignorecase = true
opt.smartcase = true

-- 外观
opt.termguicolors = true --使用终端真颜色，很多neovim主题需要
opt.signcolumn = "yes"   --左侧栏开启 debug 插件可以看见
