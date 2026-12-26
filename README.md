# Bongo Cat

Bongo Cat for the [Serpantinum](https://github.com/ilyamiro/serpantinum) bar and desktop. It drums while you type and while music plays, and falls asleep after a minute of silence. Click it to pet it.

![Bongo Cat](preview.png)

## Install

```sh
serpantinum plugin install serpantinum.bongo-cat
```

Then add **Bongo Cat** to the bar in **Settings → Bar → General**, or to the desktop with the widget editor.

## Can it see what I type?

No. It asks the compositor whether you are idle, and learns only that something was pressed or moved. It never learns which key, so it needs no access to your keyboard. Clicks and mouse movement make it drum too.

The `media` permission tells it when music plays.

## From scripts

```sh
serpantinum plugin ipc serpantinum.bongo-cat tap
serpantinum plugin ipc serpantinum.bongo-cat pet
serpantinum plugin ipc serpantinum.bongo-cat taps
```

## Credits

- The cat was drawn by [StrayRogue](https://twitter.com/StrayRogue), and [DitzyFlama](https://twitter.com/DitzyFlama) gave it the bongos.
- The SVG frames in `art/` come from [wayland-bongocat](https://github.com/saatvik333/wayland-bongocat) by saatvik333 (MIT), cropped to the cat.

The code is under the MIT license. The drawing belongs to its artist.
