# Mode 5 Genesis/Mega Drive 3D Engine Skeleton

A complete, organized Motorola 68000 source tree for a Doom-like 2.5D engine architecture on Sega Genesis / Mega Drive.

This is an engine skeleton and reference implementation, not a finished commercial game or a guaranteed cycle-perfect ROM. It provides the full module layout and working algorithms needed to continue a hardware port: startup, VDP, controller input, fixed-point math, pulse scheduling, map data, BSP traversal, wall-column projection, collision, sprites, HUD, and a Z80 audio interface.

## Design

- 320x224 target display
- 16.16 fixed-point world coordinates
- Doom-style 2.5D sectors and linedefs
- Front-to-back BSP traversal
- Vertical wall-column projection
- Near-plane clipping
- Per-column depth buffer
- VDP tile framebuffer staging in 68K RAM
- DMA upload during VBlank
- 16-bit Mode 5 timing pulse words
- Six-button-compatible three-button controller polling base

## Source files

- `src/header.asm` ROM vectors/header
- `src/main.asm` startup and frame loop
- `src/constants.asm` hardware and engine constants
- `src/ram.asm` RAM layout
- `src/vdp.asm` VDP setup, palette, DMA helpers
- `src/input.asm` controller polling
- `src/fixed.asm` fixed-point multiply/divide and helpers
- `src/trig.asm` angle conversion and lookup access
- `src/pulse.asm` preserved 16-step pulse scheduler
- `src/map.asm` sectors, vertices, linedefs, BSP nodes
- `src/bsp.asm` front-to-back traversal
- `src/render.asm` frame renderer and projection
- `src/walls.asm` wall clipping and column drawing
- `src/sprites.asm` billboard sprite pass
- `src/collision.asm` player movement and collision
- `src/audio.asm` Z80 command interface skeleton
- `src/hud.asm` status and debug display
- `src/assets.asm` palette, tiles, and lookup tables
- `src/all.asm` single assembly entry point

## Build

The included example uses vasm Motorola syntax:

```sh
vasmm68k_mot -Fbin -spaces -o mode5.bin src/all.asm
python3 tools/fix_checksum.py mode5.bin
```

Assembler dialects differ. Adjust directives if using GNU `m68k-elf-as`, asm68k, or another toolchain.

## Controls

- D-pad: move/turn
- A: strafe modifier
- B: action
- C: run
- Start: pause

## Browser preview

Open `web/demo.html` to view a 320x224 simulation of the intended wall-column renderer.
