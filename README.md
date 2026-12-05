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

Outside Emacs the keys keep these meanings: Right at the DDT prompt is
`^F`, a directory listing.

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
