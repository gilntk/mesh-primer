# mesh-primer
Mesh Primer: an unofficial learning center for MeshCore, the off-grid mesh messaging app. This repo holds the site itself (home page, About, shared header and footer), built as a Quarto website and published to Netlify. Each guide lives in its own repo and is served under the site. Not an official MeshCore project.

## Writing pages

Before you write or edit a `.md` or `.qmd` file, check `_variables.yml` at the repo root. Wherever a variable applies, use it instead of typing the value. For example, write `{{< var site-name >}}` instead of "Mesh Primer". The shortcode works in page content only, not in `_quarto.yml`.

## Analytics

The site uses GoatCounter (site code `meshcore`). Every page and download link is tracked:

- Every page: the GoatCounter script, loaded in `_quarto.yml` through `include-in-header`.
- Every download link (PDFs and other files): `data-goatcounter-click="<where the link sits>"` and `data-goatcounter-title="Download <full name of the file>"`. For example, `data-goatcounter-click="pdf-home-card" data-goatcounter-title="Download MeshCore User Guide PDF"`.

Check both attributes on every new download link before a release. The full rule is in the project plan.

## Building

- Preview while you work: `quarto preview`
- Publishing build: `quarto render --profile publish`. The `publish` profile adds `_quarto-publish.yml`, which turns on `llms.txt` output. It's kept out of `_quarto.yml` because it makes `quarto preview` jump back to the home page whenever you open another page.
