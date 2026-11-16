#!/bin/bash

# ./fetch-images.sh
# Run this to download all the grayscale altimeter tiles along with the color
# tiles. This will then merge the grayscale tiles on to the alpha channel of the
# color tiles.

# Dependancies: imagemagick

set -eu

cd "$(dirname "$0")"

if command -v magick >/dev/null 2>&1; then
  export IM=magick
elif command -v convert >/dev/null 2>&1; then
  export IM=convert
else
  echo >&2 'Imagemagick does not appear to be installed. Aborting.'
  exit 1
fi

export alpha='Mars_MGS_MOLA_DEM_mosaic_global_463m_8'
export color='Mars_Viking_MDIM21_ClrMosaic_global_232m'

download() { # row col
  set -e
  local row=$1
  local col=$2
  local filename="$row-$col.png"
  local apiURL='https://trek.nasa.gov/tiles/Mars/EQ/%s/1.0.0/default/default028mm/5/%d/%d.%s'

  if [[ ! -f "final/$filename" ]]; then
    echo %{http_code} %{filename_effective} %{size_download} %{time_total}\\n | \
      curl -sS --create-dirs -w "@-" \
        -o "$alpha/$filename" "$(printf "$apiURL" "$alpha" "$row" "$col" png)" \
        -o "$color/$filename" "$(printf "$apiURL" "$color" "$row" "$col" jpg)"

    "$IM" "$color/$filename" \( "$alpha/$filename" -colorspace gray -alpha off \) \
      -compose copy-opacity -composite "final/$filename"
  fi

  return 0
}
export -f download

mkdir -p altimeter/final altimeter/$alpha altimeter/$color

pushd altimeter
for row in $(seq 0 31); do
  for col in $(seq 0 63); do
    echo "$row" "$col"
  done
done | xargs -n 2 -P 8 bash -c 'download $@' _
popd

mkdir -p ../com.github.janka102.minecraft/lib/altimeter
cp -r altimeter/final/* ../com.github.janka102.minecraft/lib/altimeter/
