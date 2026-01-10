#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias ll='ls -lah'
# 自己定义的命令
alias cddot='cd ~/.dotfiles/'
alias cdman='cd /usr/local/share/man/man1/'
alias cdsh='cd ~/shscripts/'
alias tback='sudo grub-mkconfig -o /boot/grub/grub.cfg'

# 自己定义的函数
vim_practice(){
    cp ~/.dotfiles/vim_practice.txt /tmp/vim_practice.txt
    vim /tmp/vim_practice.txt
}
PS1='[\u@\h \W]\$ '
export EDITOR='vim' #设置默认文本编辑器是vim
export WEBKIT_DISABLE_DMABUF_RENDERER=1 #解决clash在wayland下显示问题

# bash设置
HISTSIZE=10000 # 内存中缓存的最大命令条数
HISTFILESIZE=10000 # 文件中的最大条数
