# Firul Scurt

![Title screen: a snowy town at night, one lit window in the telephone exchange](docs/title.png)

**You connect the calls. You hear everything. Somebody hears you.**

A pixel-art switchboard game set in Romania, 20 November to 22 December 1989.

- **Platforms:** macOS, Linux, Windows
- **Languages:** English, Română, Русский, Français, Deutsch, Español

![Answering a call, connecting it, listening in and sending a report](docs/gameplay.gif)

_Firul scurt_, "the short wire", was the nickname of the Party's private telephone line. You're the new night operator in a small town. Your wife Ana is due in December. Major Dobre of the Securitate would like you to listen, and to send him a slip whenever somebody says the wrong thing.

You work fourteen night shifts, spread over those five weeks. You don't know what's coming. Neither does he.

## What you do

### Work the board

Drag cables, look up numbers, juggle calls. You can only listen to one at a time.

![The switchboard with calls in progress](docs/switchboard.png)

### Answer for it

Miss too much and the Major wants a word. You may come home without your money, or without one good eye.

![Major Dobre across an interrogation table](docs/interrogation.png)

### Get Ana through the winter

Food, heat, medicine, rent. There's rarely enough for all four.

![Ana at the kitchen table](docs/home.png)

### Read what you did

The people you report turn up in the morning paper, and stop turning up on the line.

![The town newspaper: Nothing has happened in Timișoara](docs/newspaper.png)

### No two nights alike

Permits, blackouts, code words, quotas, a curfew, a hunt, a storm, an inspector in the next chair.

![The exchange during a power cut, lit by a pocket torch](docs/blackout.png)

### Six languages

Pick one on the title screen, even halfway through a game.

![The same scene in Romanian, Russian, French and German](docs/languages.png)

265 hand-written calls. Dozens of them only come because of something you did on an earlier night, and a new game starts with the ones you haven't heard. Some nights the board itself lets you down: burnt-out lamps, crossed lines, frost. There are eight endings, with a hint for each on the title screen.

## Install

**Just want to play?** Download the game for macOS, Windows or Linux from the [latest release](https://github.com/drclcomputers/Firul-Scurt/releases/latest). The steps below are for building it yourself.

### macOS 12 or later

Open `FirulScurt.xcodeproj` in Xcode and press **Run**. Or, with the Command Line Tools installed (`xcode-select --install`):

```sh
bash build_app.sh
```

### Linux

Install [Swift 5.9 or later](https://www.swift.org/install/linux/) to build, and SDL2 to run:

```sh
sudo apt install libsdl2-2.0-0      # Fedora: sudo dnf install SDL2   Arch: sudo pacman -S sdl2
bash build_linux.sh
./dist/linux/firul-scurt
```

### Windows 10 or later

Install [Swift 5.9 or later](https://www.swift.org/install/windows/), then in PowerShell:

```powershell
powershell -ExecutionPolicy Bypass -File build_windows.ps1
.\dist\windows\FirulScurt.exe
```

The script fetches SDL2 from its official releases and puts everything the game needs in `dist\windows`.

## Controls

| Do this                            | How                                                              |
| ---------------------------------- | ---------------------------------------------------------------- |
| Answer                             | Drag a **red** plug to the lit jack                              |
| Connect                            | Drag the **cream** plug of the same pair to the number they want |
| Refuse or cut off                  | Pull a plug out and let go                                       |
| Clear a finished pair (green lamp) | Click either plug, or press its number                           |
| Listen in                          | `LISTEN` under a pair, or `1` to `4`                             |
| See which cable is which           | Press a pair's instrument, or either of its cables               |
| Report                             | Click the words in the transcript, then **Send slip** (`R`)      |
| Warn them                          | **Cough** (`C`)                                                  |
| Older transcripts                  | `←` `→`                                                          |
| Directory / directives             | `Tab`                                                            |
| Speed up talk                      | Hold `Space`                                                     |
| Hold, sound, voices                | `Esc`                                                            |
| Full screen                        | Mac: the green button. Linux and Windows: `F11`                  |

The game saves at the start of every night and deletes the save when you reach an ending. The title screen shows how far your saved game is and how many of the eight endings you have found.

## Hints

- A needle that trembles in the red means someone from the Major's floor is on that line. Only those calls can be held against you.
- A cough warns the people talking. It also tells the Major that you have a cough.
- Whom you spare matters more than you'd think, around the end of December.

## Change it

```text
Sources/
  Core/         the whole game in plain Swift: rules, story, pixel renderer, sound
  FirulScurt/   the Mac shell (SpriteKit, AVAudioEngine)
  Desktop/      the Linux and Windows shell
  CShell/       a small C layer over SDL2, loaded at run time
  Checks/       validates the scripts and plays the game by itself
```

| To change                                  | Look in                                                                                             |
| ------------------------------------------ | --------------------------------------------------------------------------------------------------- |
| Calls                                      | `ContentCallsA.swift`, `ContentCallsB.swift` (nights 1 to 14), `ContentAmbient.swift` (random ones) |
| Newspapers, the Major's calls, rules, pace | `ContentNights.swift`                                                                               |
| Evenings at home, interrogations, endings  | `ContentEvents.swift`                                                                               |
| Translations                               | `LangRO.swift`, `LangRU.swift`, `LangFR.swift`, `LangDE.swift`, `LangES.swift`                      |
| Who sounds like what                       | `Voices.swift`                                                                                      |
| Prices and Ana's health                    | `Home` in `Game.swift`                                                                              |
| Pay and suspicion                          | `settle()` in `Shift.swift`                                                                         |

After a change, run one of these:

```sh
swift run -c release Checks text     # missing translations, missing letters, text that doesn't fit
swift run -c release Checks          # the same, plus eight kinds of simulated player
```

If you add a Swift file, add it to the matching target in Xcode as well.

## Credits

Fonts: Jersey 10, Tiny5, Jacquard 12 and Pixelify Sans (SIL OFL 1.1), and a 5×7 font from oled-font-5x7 (MIT), extended here with Romanian, Cyrillic and Western European letters. See `Licenses/`. The Linux and Windows versions use [SDL2](https://www.libsdl.org) (zlib licence).

The music, voices and sounds are generated by the game. The town, its people and its newspaper are invented. December 1989 isn't.

## Acknowledgement

This game was entirely generated by Claude as a way to test the new Opus 5.6 model. I only came up with the idea (a few days ago, Romania celebrated 37 years since the fall of the Communist regime, so I thought why not create something based on this event), the name, the art style and a vague idea of the story, mechanics and controls. If you don't like AI-made projects, that's fine and I won't force you to play, but if it intrigues you, give it a go and tell me what you think.

## License

MIT, see [LICENSE](LICENSE). The fonts keep their own licences, listed in `Licenses/`.
