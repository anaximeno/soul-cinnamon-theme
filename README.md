# Soul Cinnamon Theme

A Cinnamon DE theme with focus on consistency, adaptiveness, efficiency, and a modern look.

Open for contributions, just keep in mind the points above (for example regarding efficiency, using many heavy effects like box shadow or blur aren't advised since it makes the theme more resource intensive), plus make sure to take in account UX aspects for the theming.

Also the main source of truth regarding the most important theme components should be [the upstream Cinnamon theme data](https://github.com/linuxmint/cinnamon/tree/master/data/theme).

## Screenshots

![Dark Screenshot](screenshot-dark.png)
**Screenshot**: Soul Dark

![Light Screenshot](screenshot-light.png)
**Screenshot**: Soul Light

## Structure

- `src/sass`: SASS source files.
- `src/assets`: Image assets (SVGs).
- `src/templates`: Theme metadata and thumbnails.
- `scripts`: Build checks.
- `dist`: Compiled theme output.

## Compiling

Dependencies:

- `sassc`

If you're on a debian based system you can install the dependencies with:

```bash
apt install sassc
```

To build both Light and Dark variants:

```bash
make
```

To build specific variant:

```bash
make dark
# or
make light
```

## Testing

To build both variants and verify that every asset used in the styles exists, and that no unused asset is shipped:

```bash
make check
```

After compiling you can test the theme by moving the produced artifacts in the `dist/` folder to the `~/.themes/` folder in your system:

```bash
cp -r dist/* ~/.themes
```

Or using the Makefile instruction, which also runs the check above:

```bash
make install
```

## Customization

Edit `src/sass/_colors-soul-dark.scss` or `src/sass/_colors-soul-light.scss` to adjust the color palette. Edit `src/sass/_soul-main.scss` or widgets for structural changes.
