if status is-interactive
# Commands to run in interactive sessions can go here
end

# 自己定义的命令
abbr -a ophis nvim ~/.local/share/fish/fish_history
abbr -a confish nvim ~/.dotfiles/fish/.config/fish/config.fish
abbr -a refish source ~/.config/fish/config.fish
abbr -a ll ls -lah
abbr -a cddot cd ~/.dotfiles/
abbr -a cdman cd /usr/local/share/man/man1/
abbr -a cdsh cd ~/shscripts/
abbr -a cdfish cd ~/.config/fish/
abbr -a cdyazi cd ~/.config/yazi/
set -Ux EDITOR nvim #设置默认文本编辑器是neovim
set -Ux EWEBKIT_DISABLE_DMABUF_RENDERER 1 #解决clash在wayland下显示问题
set -Ux fish_prompt_pwd_dir_length 0 #让fish显示的路径不缩短

# yazi的启动函数 y启动 q退出 不想改变目录就Q
function y
	set tmp (mktemp -t "yazi-cwd.XXXXXX")
	command yazi $argv --cwd-file="$tmp"
	if read -z cwd < "$tmp"; and [ "$cwd" != "$PWD" ]; and test -d "$cwd"
		builtin cd -- "$cwd"
	end
	rm -f -- "$tmp"
end

# function clearhis
#    /usr/bin/fish /home/levango/shscripts/fish/clear_fish-history.sh
# end
