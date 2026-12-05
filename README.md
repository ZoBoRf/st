# About this fork

This fork of st is set up for ITS (the Incompatible Timesharing System)
over telnet. It is described in
[4. `st` with cursor keys for Emacs](https://github.com/ZoBoRf/ZIL-Tool-Chain-Revisited/blob/main/docs/USING-ITS.md#4-st-with-cursor-keys-for-emacs).
The branch `master-rob` holds the changes; `master` tracks upstream st.

The author connects with [suckless `st`](https://st.suckless.org/),
80x25, font Liberation Mono 18 (see `go.sh` and `goshell.sh`):

```sh
st -g 80x25 -t ITS -f "Liberation Mono:pixelsize=18:antialias=true:autohint=true" \
   -e sh -c 'TERM=vt100 exec telnet 192.168.1.100'
```

ITS Emacs doesn't understand the VT100 escape sequences that cursor
keys normally send. Instead, Emacs moves with control keys: `^P` up,
`^N` down, `^B` left, `^F` right. So in this `st` the cursor keys send
exactly those characters. The change is in `config.h`:

| Key | Normally sends | Sends here |
|---|---|---|
| Up | `ESC [ A` / `ESC O A` | `^P` (`\020`) |
| Down | `ESC [ B` / `ESC O B` | `^N` (`\016`) |
| Left | `ESC [ D` / `ESC O D` | `^B` (`\002`) |
| Right | `ESC [ C` / `ESC O C` | `^F` (`\006`) |
| Mouse wheel up | `^Y` (`\031`) | `^P` (`\020`) |
| Mouse wheel down | `^E` (`\005`) | `^N` (`\016`) |

Outside Emacs the keys keep these meanings: Right at the DDT prompt is
`^F`, a directory listing.

## Scrollback

This `st` has the suckless
[scrollback patch](https://st.suckless.org/patches/scrollback/), with a
history of 2000 lines (`HISTSIZE` in `st.c`). Scrolling happens in `st`
only; nothing is sent to ITS.

| Keys | Scrolls |
|---|---|
| Shift+PageUp / Shift+PageDown | one screen minus one line |
| Shift+mouse wheel | 3 lines per notch |

The plain mouse wheel sends `^P` / `^N` to the program, like the Up and
Down keys (see the table above), so in Emacs it moves the cursor one
line per notch.

To change how many lines Shift+mouse wheel scrolls, edit `{.i = 3}` on
the `ShiftMask` `Button4` / `Button5` lines of `mshortcuts` in
`config.h` and rebuild.

## Logging out

After `:logout` the screen shows something like:

```
DB ITS 1652  Console 11 Free. 12:59:40
```

The telnet connection stays open for another 20 to 40 seconds; at this
point `^Z` would log you in again. ITS's telnet server (TELSER) checks
its terminal every 20 seconds and closes the connection only after
finding it free twice in a row (`src/sysnet/telser.175` in the ITS
sources). Then `telnet` exits, and `st` closes its window, as it always
does when the program inside it ends.

To close the window right away, escape to the telnet client with `^]`
and type `quit`. On a German keyboard `]` is AltGr+9, which is awkward
with Ctrl; press **Ctrl+5** instead. Under X11, Ctrl+5 sends the same
character (0x1D) on any layout.

`go.sh` writes `st`'s error output to `~/.cache/st-its.log`. ITS sends
setup sequences for its `aaa` (Ann Arbor Ambassador) terminal type that
`st` doesn't know; `st` ignores them and logs an `erresc: unknown ...`
line for each.

---

*The original st README follows.*

# st - simple terminal

st is a simple terminal emulator for X which sucks less.

## Requirements

In order to build st you need the Xlib header files.

## Installation

Edit `config.mk` to match your local setup (st is installed into
the `/usr/local` namespace by default).

Afterwards enter the following command to build and install st (if
necessary as root):

```sh
make clean install
```

## Running st

If you did not install st with `make clean install`, you must compile
the st terminfo entry with the following command:

```sh
tic -sx st.info
```

See the man page for additional details.

## Credits

Based on Aurélien APTEL `<aurelien dot aptel at gmail dot com>` bt source code.
