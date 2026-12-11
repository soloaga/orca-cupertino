<img src="images/cover.png" alt="Cupertino for Orca: true black and pure white">

# Cupertino

A theme for [Orca](https://github.com/stablyai/orca) that looks like it shipped with macOS.

- **Cupertino Dark** is true black, `#000000`, everywhere.
- **Cupertino Light** is pure white, `#ffffff`, everywhere.
- No light grays. Hover and selection use a tint of system blue instead.
- Every color comes from the macOS system palette.
- Every text color meets WCAG AA contrast, 4.5:1 or more.

Each theme covers the app, the chat, the editor and the terminal. In the chat, your messages sit in a system blue bubble.

| Dark | Light |
|---|---|
| <img src="images/dark.png" alt="Cupertino Dark"> | <img src="images/light.png" alt="Cupertino Light"> |

## Install

From Orca: **Settings → Plugins**, search for **Cupertino** and install it.

From a terminal:

```sh
orca plugin install soloaga/orca-cupertino
```

Then pick the themes in **Settings → Appearance**:

1. Set **Theme** to **System**, so Orca follows macOS.
2. Set **Dark theme** to **Cupertino Dark** and **Light theme** to **Cupertino Light**.
3. Under **Terminal**, pick the same two names.

The plugin is data only. It runs no code and asks for no access.

## Palette

System colors from Apple's [Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/color), checked on 2026-12-10.

| | Dark | Light |
|---|---|---|
| Background | `#000000` | `#ffffff` |
| Text | `#ffffff` | `#000000` |
| Secondary text | `rgba(235,235,245,.6)` | `#6e6e73` |
| Accent | `#0091ff` | `#0088ff` |
| Elevated surfaces | `#1c1c1e` | `#ffffff` |
| Red · Green · Yellow | `#ff4245` `#30d158` `#ffd600` | `#d70015` `#1e7a34` `#8a5a00` |
| Blue · Magenta · Cyan | `#0091ff` `#db34f2` `#3cd3fe` | `#0059d6` `#9a2bb0` `#00739e` |

On white, the bright system colors fall below 4.5:1. The light terminal uses darker shades of the same hues to stay readable.

### Pairs well with

- **SF Mono** for the terminal and the editor.
- A dark pane divider of `#1c1c1e`, in the terminal appearance settings.

## Develop

```sh
orca plugin validate .
orca plugin dev watch .
```

`design/` holds the HTML behind the images in `images/`. Run `sh design/capture.sh` inside Orca to render them again.

## License

[MIT](LICENSE). Apple, macOS and SF Mono are trademarks of Apple Inc. This project is not affiliated with Apple.
