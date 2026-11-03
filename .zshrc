# Use powerline
USE_POWERLINE="true"
# Has weird character width
# Example:
#    is not a diamond
HAS_WIDECHARS="false"
# Source manjaro-zsh-configuration
if [[ -e /usr/share/zsh/manjaro-zsh-config ]]; then
  source /usr/share/zsh/manjaro-zsh-config
fi
# Use manjaro zsh prompt
if [[ -e /usr/share/zsh/manjaro-zsh-prompt ]]; then
  source /usr/share/zsh/manjaro-zsh-prompt
fi

export PATH=$PATH:~/prog/cmake/bin:~/prog/SlimScript/bin/Release/net6.0/publish:~/prog/gf:~/prog/DrMemory/bin:~/prog/arduino:~/prog/odin:~/prog/cmake/bin:~/prog/git-delta
export PATH=$PATH:~/proj/CSR/build/bin/Release:~/proj/JASM/build/bin/Release:~/prog/zig

cd ~/Desktop

clear
tmux
fastfetch
export PATH=/home/joseph/.local/bin:/usr/local/sbin:/usr/local/bin:/usr/bin:/usr/bin/site_perl:/usr/bin/vendor_perl:/usr/bin/core_perl:/home/joseph/prog/cmake/bin:/home/joseph/prog/SlimScript/bin/Release/net6.0/publish:/home/joseph/prog/gf:/home/joseph/prog/DrMemory/bin:/home/joseph/prog/arduino:/home/joseph/prog/odin:/home/joseph/prog/cmake/bin:/home/joseph/prog/git-delta:/home/joseph/proj/CSR/build/bin/Release:/home/joseph/proj/JASM/build/bin/Release:/home/joseph/prog/zig:/home/joseph/prog/cmake/bin:/home/joseph/prog/SlimScript/bin/Release/net6.0/publish:/home/joseph/prog/gf:/home/joseph/prog/DrMemory/bin:/home/joseph/prog/arduino:/home/joseph/prog/odin:/home/joseph/prog/cmake/bin:/home/joseph/prog/git-delta:/home/joseph/proj/CSR/build/bin/Release:/home/joseph/proj/JASM/build/bin/Release:/home/joseph/prog/zig:/home/joseph/prog/android/platform-tools
export PATH=/home/joseph/.local/bin:/usr/local/sbin:/usr/local/bin:/usr/bin:/usr/bin/site_perl:/usr/bin/vendor_perl:/usr/bin/core_perl:/home/joseph/prog/cmake/bin:/home/joseph/prog/SlimScript/bin/Release/net6.0/publish:/home/joseph/prog/gf:/home/joseph/prog/DrMemory/bin:/home/joseph/prog/arduino:/home/joseph/prog/odin:/home/joseph/prog/cmake/bin:/home/joseph/prog/git-delta:/home/joseph/proj/CSR/build/bin/Release:/home/joseph/proj/JASM/build/bin/Release:/home/joseph/prog/zig:/home/joseph/prog/cmake/bin:/home/joseph/prog/SlimScript/bin/Release/net6.0/publish:/home/joseph/prog/gf:/home/joseph/prog/DrMemory/bin:/home/joseph/prog/arduino:/home/joseph/prog/odin:/home/joseph/prog/cmake/bin:/home/joseph/prog/git-delta:/home/joseph/proj/CSR/build/bin/Release:/home/joseph/proj/JASM/build/bin/Release:/home/joseph/prog/zig:/home/joseph/prog/android/platform-tools:/home/joseph/prog/SimulIDE_2
export PATH=$PATH:/home/joseph/.platformio/penv/bin:~/prog/lua-amalg/src:/home/joseph/prog/xtensa-lx106-elf/bin:/home/joseph/prog/qemu-xtensa/build
export PATH=$PATH:~/Desktop/proj/Jedy/build:~/Desktop/proj/Cole/zig-out/releasefast-linux-x86_64/v0.0.1:~/prog/zig:~/prog/rar

source /home/joseph/prog/Vivado/2026.1/Vivado/settings64.sh
