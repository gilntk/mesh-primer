# mesh-primer
Mesh Primer: an unofficial learning center for MeshCore, the off-grid mesh messaging app. This repo holds the site itself (home page, About, shared header and footer), built as a Quarto website and published to Netlify. Each guide lives in its own repo and is served under the site. Not an official MeshCore project.

## Writing pages

Before you write or edit a `.md` or `.qmd` file, check `_variables.yml` at the repo root. Wherever a variable applies, use it instead of typing the value. For example, write `{{< var site-name >}}` instead of "Mesh Primer". The shortcode works in page content only, not in `_quarto.yml`.
