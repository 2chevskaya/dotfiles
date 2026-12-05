function help
{
  echo "[info] <help message>"
  echo "bash-script for applying wallpapers by preset"
  echo "usage: $0 <preset name | --help>"
}

if [ $# -ne 1 ]; then
  echo "[error] only 1 argument expected (preset name)"
  help
  exit 1
fi

if [ "$1" == "h" ] || [ "$1" == "help" ] || [ "$1" == "-h" ] || [ "$1" == "--help" ]; then
  help
  exit 0
fi

if [ "$1" == "PowerSaver" ] || [ "$1" == "RainyBubbles_1" ]; then
  echo "[info] $1 preset requested, no wallpapers needed"
  echo "[info] exiting without doing anything"
  exit 0
fi

preset="$1"

mydir="$(dirname "$0")"
cd "$mydir" || exit 1

function kill_wp_holder
{
  local holder="$1"
  pid="$(pgrep -f "$holder" 2>/dev/null)"
  if [ "$pid" != "" ]; then
    kill "$pid"
  fi
}

function kill_old_wp
{
  kill_wp_holder swaybg
  kill_wp_holder mpvpaper
  kill_wp_holder gslapper
}

wallpapers_dir="wallpapers"
if [ ! -d "$wallpapers_dir" ]; then
  echo "[error] Expected '$wallpapers_dir' in '$mydir'"
  echo "[error] Exiting without doing anything"
  exit 1
fi
cd "$wallpapers_dir" || exit 1

function run_new_wp
{
  new_wp_file="$(find . -name "$preset.*" 2>/dev/null | head -n 1)"
  if [ -z "$new_wp_file" ]; then
    echo "[warning] no wallpapers found by preset name '$preset'"
    echo "[info] searching by name '$preset.*'"
    echo "[info] exiting without doing anything"
    exit 1
  fi

  ext="${new_wp_file##*.}"
  ext="${ext,,}"

  case "$ext" in
    mp4|mkv|webm|mov|avi|flv|wmv|m4v|gif)
      mpvpaper -o "panscan=1.0 no-audio loop" "*" "$new_wp_file" 1>/dev/null 2>&1 & disown
      # gslapper -r 60 -o "panscan=1.0 no-audio loop" '*' "$new_wp_file" 1>/dev/null 2>&1 & disown
      ;;
    *)
      swaybg --image "$new_wp_file" --mode fill 1>/dev/null 2>&1 & disown
      ;;
  esac
}

kill_old_wp
run_new_wp
