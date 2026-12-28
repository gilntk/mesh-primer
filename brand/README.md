# Mesh Primer brand

The visual identity of Mesh Primer: the logo, colors, type, and artwork, and which file to use where.

The SVG files in this folder are the masters. Every other format is made from them by `export.sh`. Never edit an exported file by hand: change the master, then rerun the script.

## Files

### Masters (this folder)

| File | What it is |
|---|---|
| `logo.svg` | The logo mark: a hexagon of 7 nodes with links in 5 orange steps. |
| `logo-small.svg` | The simplified mark for small sizes (32 px and under): thicker lines, bigger nodes, 3 orange steps. |
| `hero-mesh.svg` | The hero artwork: the logo's pattern grown into a hexagon with 3 nodes on a side. |
| `link-preview.svg` | The image shown when a link to the site is shared, 1200 × 630. |
| `export.sh` | Renders the masters into the files below. |

### Exports (used by the site)

Run `./brand/export.sh` from the repo root. Outputs are committed, so the publish build needs no graphics tools.

| File | Used for |
|---|---|
| `images/logo.svg` | The navbar logo, next to the site name. |
| `images/favicon.svg` | The browser tab icon. |
| `images/hero-mesh.svg` | The home page hero. |
| `images/link-preview.png` | The preview image when a link is shared on Facebook, Discord, and similar sites. |
| `images/apple-touch-icon.png` | The icon when someone adds the site to an iPhone or iPad home screen. |
| `images/logo-512.png` | A square PNG for avatars, YouTube, and slides. |
| `favicon.ico` | The tab icon for older browsers. |

## Logo

- Use `logo.svg` at 40 px and larger. Use `logo-small.svg` below that.
- Leave clear space around the mark equal to at least one node's width.
- On a white or light background only. The mark isn't designed for dark backgrounds yet.
- Next to the name, the mark sits to the left of "Mesh Primer" set in Space Grotesk.
- Don't recolor the mark, reorder the orange steps, or add effects.

## Colors

Blue is the base and orange is the accent.

| Color | Hex | Job |
|---|---|---|
| Blue | `#1D5C8A` | Logo nodes, secondary buttons, outlines. |
| Orange, step 1 | `#FDBA74` | Mesh links, lightest (left). |
| Orange, step 2 | `#FB923C` | Mesh links. |
| Orange, step 3 | `#F97316` | Mesh links, card top edges, accents. |
| Orange, step 4 | `#EA580C` | Mesh links. |
| Orange, step 5 | `#C2410C` | Mesh links, darkest (right). Also orange text, links, and primary buttons, since it's readable on white. |
| Ink | `#1F2328` | Headings. |
| Body | `#3D444D` | Body text on the home page. |
| Muted | `#57606A` | Labels and secondary text. |
| Border | `#D0D7DE` | Card borders and dividers. |
| Tint | `#F6F8FA` | The hero background. |

- Don't use the lighter oranges (steps 1 to 4) for text. They're too light to read on white.
- The orange steps always run light to dark, left to right.

## Type

- **Headings and the site name:** Space Grotesk, weight 600 or 700.
- **Body text:** the Quarto theme's font (Cosmo). The link preview image uses Inter.

## Artwork

- The hero mesh repeats the logo's pattern at a larger scale, so the logo reads as one piece of the larger mesh.
- Mesh links are always the 5 orange steps, and nodes are always white with a blue outline.

## Don'ts

- Don't use the MeshCore logo or wordmark anywhere on the site. Mesh Primer isn't an official MeshCore project.
- Don't add photos of real people or real users' names; the guides use Alice and Bob.

## Where the decisions came from

The options considered, from simple lattices to the final E6 mark, and the home page mockup are on the "Mesh Primer logo options" design canvas in Claude.
