# homebrew-ascii-motion

Homebrew tap for [`ascii-motion`](https://github.com/c4rl0s04/ascii-motion), a CLI that renders videos as ASCII animations in ANSI terminals.

## Install

```bash
brew tap c4rl0s04/ascii-motion
brew install ascii-motion
```

Or install without explicitly tapping first:

```bash
brew install c4rl0s04/ascii-motion/ascii-motion
```

## Use

```bash
ascii-motion video.mp4 --width 120
ascii-motion video.mp4 --fit-terminal
ascii-motion video.mp4 --benchmark
```

## Notes

The initial formula targets Apple Silicon macOS and uses Homebrew Python 3.13 with prebuilt Python wheels for NumPy and OpenCV.
