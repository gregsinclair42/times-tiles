# Times Tiles

A block-placement puzzle for practising multiplication and division. The whole game is one file, `Times Tiles.html`, with no build step or server. Double-click it to play, or copy it to another computer.

Play it online: https://gregsinclair42.github.io/times-tiles/

## How it plays

- The board is a 10×10 grid. Three blocks wait in the tray.
- Each block is locked behind a question. Tap it, answer on the number pad, and it unlocks.
- Drag an unlocked block onto the grid. A full row or column clears.
- The game ends when none of the blocks in the tray fit.

## How the blocks show the maths

- **Array blocks** are rectangles: `3 × 4` is 3 rows of 4 squares. As a division question the same block reads `12 ÷ 3`: 12 squares in 3 rows, how many in each row?
- **Equal-group blocks** are used for bigger facts. `7 × 8` is a 7-cell block with an 8 on each cell. As a division question (`56 ÷ 7`) the cells show `?` until it is solved.

A fact becomes an array block when its product is 16 or less (65% of the time); otherwise it becomes an equal-group block with the smaller factor as the number of cells.

## Learning support

- A wrong answer shows a skip-counting hint. After three wrong answers the answer is shown and she types it in.
- Facts answered wrong come back more often (35% of new blocks draw from them) until answered right on the first try.
- The game-over screen lists the facts to practise.

## Sound and effects

- A right answer plays a rising chime, flashes the screen green and throws confetti from the answer box. The unlocked block pulses in the tray.
- A cleared row or column plays a sweep and chime (longer for two or more lines), flashes the screen gold, shakes the board, and each cleared square flashes white and bursts.
- Smaller sounds mark picking up a block, placing it, a wrong answer and game over.
- Sounds are synthesised in the browser with Web Audio, so there are no audio files. The **Sound on / Sound off** button in the header mutes them, and the choice is saved.
- Flashes, confetti and the shake are skipped when the device asks for reduced motion.

## Levels

By default the game gets harder as she learns. Each level adds one new thing, and the newly added tables come up about half the time.

| Level | What it covers |
| --- | --- |
| 1 | ×2, ×5, ×10, multiplying only |
| 2 | adds ×3 and ×4 |
| 3 | adds division |
| 4 | adds ×6 |
| 5 | adds ×9 |
| 6 | adds ×7 |
| 7 | adds ×8 |
| 8 | adds ×11 |
| 9 | adds ×12 |
| 10 | the other number goes up to 12 (so up to 12 × 12) |

- Each answer that is right on the first try fills one step of the level bar. A wrong answer takes one step back. Ten steps moves her up a level.
- The level and progress carry over between games and visits.
- Blocks already in the tray stay as they are when she levels up; new blocks use the new level.

## Settings

The **Levels** button opens the settings:

- **Get harder as I learn** (default): shows the current level, with − and + to move her to any level by hand. Changing the level resets the bar.
- **Pick the tables myself**: choose which times tables (1 to 12) and whether questions are ×, ÷ or both. The level bar is hidden and nothing changes automatically.

Outside level 10 the other factor is always 2 to 10. Settings, level, the sound choice and best score are kept in the browser's `localStorage` under `timesTiles.v1`, so they are per device.

## Scoring

- Right on the first try: 10 points. Right after a miss: 3.
- Placing a block: 1 point per cell.
- Clearing lines: 20 × lines², so two lines at once score 80.

## Running it

Double-click `Times Tiles.html` to open it in a browser. The only thing it loads from the internet is two Google fonts; offline it falls back to system fonts.

To serve it to another device on the same network instead:

```bash
python3 -m http.server 8765
```

Then open `http://<this-computer's-address>:8765/Times%20Tiles.html` on the other device.

## Hosting on GitHub Pages

The repository is served by GitHub Pages from the root of the `main` branch. Pages needs an `index.html`, so that file is a one-line redirect to `Times Tiles.html`; the game itself stays in the one file. Pushing to `main` updates the site within a minute or two.
