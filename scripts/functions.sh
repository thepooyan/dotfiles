#!/bin/bash

mountDev() {
  sudo mount /dev/sda1 /mnt/a
  sudo mount /dev/sda2 /mnt/b
  sudo mount /dev/sda3 /mnt/c
  sudo mount /dev/sda4 /mnt/d
}

listFileTypes() {
 find . -type f -name '*.*' | sed -n 's/.*\.//p' | sort -u
}

tdl() {
  todo.sh ls
  echo 
  read something
  clear
  eval "todo.sh $something"
  echo 
  echo
  tdl
}
 
cm() {
  git ad
  git cm "$*"
}

totalCode() {
  tokei .
}

board() {
  nvim ~/.Board/board.md
}

getpass() {
 pass generate --clip $1
}

tkanata() {
  if systemctl --user is-active --quiet kanata.service; then
    systemctl stop --user kanata.service
  else
    systemctl start --user kanata.service
  fi
}

search() {
  nix-search $1 | less
}

install() {
  nix-env -iA nixpkgs.$1
}

remove() {
  nix-env -e $1
}

docker_cdi() {
  docker rmi $(docker images -f "dangling=true" -q)
}

shecan() {
  name=$(nmcli con show --active | sed -n '2p' | awk '{print $1}')
  nmcli con mod $name ipv4.dns "178.22.122.100 185.51.200.2"
  sudo systemctl restart NetworkManager
}

unshecan() {
  name=$(nmcli con show --active | sed -n '2p' | awk '{print $1}')
  nmcli con mod $name ipv4.dns ""
  sudo systemctl restart NetworkManager
}

isshecan() {
  name=$(nmcli con show --active | sed -n '2p' | awk '{print $1}')
  echo active connection: $name | in green
  nmcli con show $name | grep ipv4.dns | in white
}

pooyan() {
  nmcli dev wifi rescan
  nmcli dev wifi connect pooyan password $(pass show wifi/pooyan)
}

in() {
  declare -A colors
  colors=(
    ["red"]='\033[0;31m'
    ["green"]='\033[0;32m'
    ["yellow"]='\033[0;33m'
    ["blue"]='\033[0;34m'
    ["purple"]='\033[0;35m'
    ["cyan"]='\033[0;36m'
    ["white"]='\033[0;37m'
    ["reset"]='\033[0m'
  )

  local color="$1"
  shift
  if [ ! "$@" = "" ];then
    text="$@" 
  else
    read text
  fi
  local color_code="${colors[$color]}"

  if [[ -z "$color_code" ]]; then
    echo "Color not recognized. Available colors: ${!colors[@]}"
    return 1
  fi

  echo -e "${color_code}${text}${colors["reset"]}"
}

run() {
  if [ ! -x $1 ];then
    chmod +x $1
  fi
  ./$1
}

dot() {
  zde dot
}

arti() {
  zde arti
}

mini() {
  zde mini
}

doc() {
  zde Document
}

not() {
  cd notes
  vim 0_start.md

  # after exit

  if git diff --quiet; then
    echo "Empty diff"
    return
  fi

  git add .
  git commit -m "$(date +"%D %a %r")"
  git push origin master && {
    echo
      echo push successful!!
    } || {
      echo
      echo push failed!!
    }
}

vaults() {
  cd "/home/pooyan/Obsidian/" 
  ar="$(ls | fzf)"
  if [ ! -n "$ar" ]; then
    echo choose one :/
    return
  fi
  cd $ar
  vim .
  if git diff --quiet; then
    echo "Empty diff"
    return
  fi

  git add .
  git commit -m "$(date +"%D %a %r")"
  git push origin master && {
    echo
      echo push successful!!
    } || {
      echo
      echo push failed!!
    }
}

get_pass() {
  pass show $1
}

vim() {
  nvim "$1"
}

ide() {
  cc && nvim .
}

zde() {
  cd $@ 
  nvim .
}

cc() {
  cd "$(fuzzyFindFolder)"
}

fuzzyFindFolder() {
  find . -type d | fzf
}

nekoray() {
  get_pass pass | sudo -S ~/appImages/nekoray
}

clipboard() {
  [ ! -z "$1" ] && {
    echo "$@" | xclip -selection clipboard
  } || {
    read -r input
      echo "$input" | xclip -selection clipboard
    }
  }

  clickdent() {
    sshpass -p $(get_pass servers/clickdent/pass) ssh -p 8022 $(get_pass servers/clickdent/ip)
  }

  sendTo() {
    sshpass -p "$(get_pass servers/clickdent/pass)" scp -P 8022 $1 $(pass show servers/clickdent/ip):/home/salmani
  }

  viewClipboard() {
    xclip -o -sel clip
  }

  watchc() {
    ls * | entr -c $@
  }

  watch() {
    if [ -f $1 ]; then 
      if [ ! -x $1 ];then
        echo making the file executable
        chmod +x $1
      fi
      ls * | entr sh -cc "clear && ./$1"
      return
    fi
    if command -v $1 &> /dev/null;then
      args=$@
      ls * | entr sh -cc "clear;$args"
      return
    fi
    echo arg specified is neither a file or a command
  }

  generate_pacman_logs() {
    grep "pacman -S [a-zA-Z].*" /var/log/pacman.log | awk -F"'" '{print $2}' | awk '!seen[$0]++' | tac | cat
  }

  fm() {
    if [ $1 ]; then
      $FILE_MNGR $1&
    else
      $FILE_MNGR "$(fuzzyFindFolder)"
    fi
  }

  regenerate_spotify() {
    pass remove spoti
    pass generate -c spoti
  }

  zipall() {
    for file in *; do
      if [ -f "$file" ]; then
        zip "${file}.zip" "$file"
      fi
    done
  }
