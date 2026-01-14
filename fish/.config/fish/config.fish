if status is-interactive
# Commands to run in interactive sessions can go here
end

# 自己定义的命令
abbr -a ophis vim ~/.local/share/fish/fish_history
abbr -a confish vim ~/.dotfiles/fish/.config/fish/config.fish
abbr -a refish source ~/.config/fish/config.fish
abbr -a ll ls -lah
abbr -a cddot cd ~/.dotfiles/
abbr -a cdman cd /usr/local/share/man/man1/
abbr -a cdsh cd ~/shscripts/
set -gx EDITOR vim #设置默认文本编辑器是vim
set -gx EWEBKIT_DISABLE_DMABUF_RENDERER 1 #解决clash在wayland下显示问题

function prompt_pwd
    pwd
end
