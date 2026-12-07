#!/bin/sh
# "Sum Tiles.html" is "Times Tiles.html" with the game switched to adding and taking away.
# Edit "Times Tiles.html", then run this to regenerate the other file.
cd "$(dirname "$0")" || exit 1
sed -e 's/data-game="times"/data-game="sums"/' \
    -e 's#<title>Times Tiles</title>#<title>Sum Tiles</title>#' \
    "Times Tiles.html" > "Sum Tiles.html"
echo "Wrote Sum Tiles.html"
