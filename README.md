# Times Tiles and Sum Tiles

Two block-placement puzzles for practising arithmetic:

- **Times Tiles** (`Times Tiles.html`): multiplying and dividing.
- **Sum Tiles** (`Sum Tiles.html`): adding and taking away.

Each game is one self-contained file with no build step or server. Double-click it to play, or copy it to another computer.

Play online: https://gregsinclair42.github.io/times-tiles/

## How they play

- The board is a 10×10 grid. Three blocks wait in the tray.
- Each block is locked behind a question. Tap it, answer on the number pad, and it unlocks.
- Drag an unlocked block onto the grid. A full row or column clears.
- The game ends when none of the blocks in the tray fit.

## How the blocks show the maths

### Times Tiles

- **Array blocks** are rectangles: `3 × 4` is 3 rows of 4 squares. As a division question the same block reads `12 ÷ 3`: 12 squares in 3 rows, how many in each row?
- **Equal-group blocks** are used for bigger facts. `7 × 8` is a 7-cell block with an 8 on each cell. As a division question (`56 ÷ 7`) the cells show `?` until it is solved.

A fact becomes an array block when its product is 16 or less (65% of the time); otherwise it becomes an equal-group block with the smaller factor as the number of cells.

### Sum Tiles

- **Counting blocks** are used when the numbers are 10 or less (80% of the time). `3 + 4` is a 7-square block with 3 squares in one colour and 4 in another. `7 − 3` is a 7-square block with 3 squares crossed out.
- **Number blocks** have one cell per number. `8 + 7` is a two-cell block; in the question the cells are drawn as dot patterns (like dominoes) when every number is 9 or less, and as numerals otherwise. `15 − 7` is a two-cell block showing `7` and `?`: two parts that make 15.
- **Two-digit sums** split each number into tens and ones, so `34 + 25` is a four-cell block showing `30`, `4`, `20`, `5`.

## Blocks that suit the board

The game picks blocks that help her keep going:

- For each new block it looks at up to 8 possible questions and keeps the one whose block scores best on the current board.
- A block scores highest if it can complete a row or column somewhere. After that, it scores by how snugly it can sit against walls and other blocks.
- Equal-group, counting and number blocks can be drawn in several shapes, so every shape, turn and flip is tried and the best one is used. Array blocks keep their rows-by-columns shape.
- A little randomness is mixed in so the questions stay varied.

The header shows **Solved**, a count of blocks solved this game, which only goes up.

## Learning support

A wrong answer never costs anything: no points, level progress or counters go down, and there is no buzzer or red mark.

- A wrong answer shows a hint: skip counting in Times Tiles; counting on, counting back, or tens-then-ones in Sum Tiles. After three wrong answers the answer is shown and she types it in.
- Facts answered wrong come back more often (35% of new blocks draw from them) until answered right on the first try.
- The game-over screen lists the facts to practise.

## Sound and effects

- A right answer plays a short, quiet, mellow rising chime (it is the sound she hears most), flashes the screen green and throws confetti from the answer box. The unlocked block pulses in the tray.
- A cleared row or column plays a sweep and chord (longer for two or more lines), flashes the screen gold, shakes the board, and each cleared square flashes white and bursts.
- Placing a block makes a short click, like a wooden block being set down. Smaller sounds mark picking up a block, a level-up and game over. A wrong answer gets a single soft neutral note and a small pulse of the answer box.
- Sounds are synthesised in the browser with Web Audio, so there are no audio files. Each note is two detuned saw waves and a sine through a low-pass filter, with a soft echo on everything and a compressor so overlapping sounds cannot stack up loud. The **Sound on / Sound off** button in the header mutes them, and the choice is saved.
- Flashes, confetti and the shake are skipped when the device asks for reduced motion.

## Levels

By default each game gets harder as she learns. Each level adds one new thing.

- Each answer that is right on the first try fills one step of the level bar. Ten steps moves her up a level. The bar never goes down.
- The level and progress carry over between games and visits. Each game keeps its own.
- Blocks already in the tray stay as they are when she levels up; new blocks use the new level.

### Times Tiles levels

Newly added tables come up about half the time.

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

### Sum Tiles levels

| Level | What it covers |
| --- | --- |
| 1 | adding, answers up to 5 |
| 2 | adding, answers up to 10 |
| 3 | adds taking away, within 10 |
| 4 | adding up to 20 |
| 5 | taking away within 20 |
| 6 | adds three numbers at once (total up to 20) |
| 7 | adding two-digit numbers, no carrying |
| 8 | taking away two-digit numbers, no borrowing |
| 9 | adding two-digit numbers with carrying |

From level 7, about a third of questions still come from the within-20 range. Two-digit answers stay below 100. Subtraction with borrowing is not covered.

## Settings

The **Levels** button opens the settings:

- **Get harder as I learn** (default): shows the current level, with − and + to move to any level by hand. Changing the level resets the bar.
- **Pick the tables myself**: the level bar is hidden and nothing changes automatically.
  - Times Tiles: choose which times tables (1 to 12) and whether questions are ×, ÷ or both. The other factor is always 2 to 10.
  - Sum Tiles: choose how big the numbers get (5, 10, 20 or 100) and whether questions are +, − or both.

Settings, level, the sound choice and best score are kept in the browser's `localStorage`, under `timesTiles.v1` for Times Tiles and `sumTiles.v1` for Sum Tiles, so they are per device and per game.

## Scoring

- A right answer: 10 points, however many tries it took.
- Placing a block: 1 point per cell.
- Clearing lines: 20 × lines², so two lines at once score 80.

## Files

| File | What it is |
| --- | --- |
| `Times Tiles.html` | The source for both games. All the code for both lives here. |
| `Sum Tiles.html` | Generated copy with `data-game="sums"` on the `<html>` tag and a different `<title>`. Do not edit by hand. |
| `build.sh` | Regenerates `Sum Tiles.html` from `Times Tiles.html`. |
| `index.html` | Landing page with a link to each game, used by GitHub Pages. |

After changing `Times Tiles.html`:

```bash
./build.sh
```

## Running it

Double-click either game file to open it in a browser. The only thing a game loads from the internet is two Google fonts; offline it falls back to system fonts.

To serve the folder to another device on the same network instead:

```bash
python3 -m http.server 8765
```

Then open `http://<this-computer's-address>:8765/` on the other device.

## Hosting on GitHub Pages

The repository is served by GitHub Pages from the root of the `main` branch. Pushing to `main` updates the site within a minute or two.
