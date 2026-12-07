# cubefold-site

Website of the iPhone game **Cubefold** by MaveroSystems: privacy policy, legal notice (Impressum) and support, in English and
German. Published with GitHub Pages from the branch `main`, folder `/`: https://vntghood-dotcom.github.io/cubefold-site/

## Structure

| Path | Page |
|---|---|
| `index.html` | Home (English) |
| `privacy/index.html` | Privacy Policy |
| `imprint/index.html` | Legal Notice |
| `support/index.html` | Support |
| `de/index.html` | Startseite (Deutsch) |
| `de/datenschutz/index.html` | Datenschutzerklärung |
| `de/impressum/index.html` | Impressum |
| `de/support/index.html` | Support |
| `style.css` | the only stylesheet (system font, light and dark mode) |
| `check.sh` | check before publishing |
| `.nojekyll` | GitHub Pages serves the files as they are |

Plain HTML and one CSS file: no build tool, no JavaScript, no cookies, no analytics, nothing loaded from another host. Every link
between the pages is relative, so the site works under `/cubefold-site/` and on its own domain alike.

## Changing a text

1. Edit the page's `index.html` directly (and its counterpart in the other language). Paragraphs are `<p>`, lists `<ul>`,
   section headings `<h2>`, subsections `<h3>`; e-mail addresses are `mailto:` links.
2. Run `./check.sh` - it fails if a placeholder (`{{`) is left or a page loads or links something from another host
   (only the privacy pages of Google, Firebase, Apple and GitHub may be linked).
3. Commit and push to `main`; GitHub Pages publishes within a few minutes.

**Changes to the privacy policy (Datenschutzerklärung) or the legal notice (Impressum) are agreed with the owner first**,
Alexander Schuster, MaveroSystems. Their wording is the owner's; update the date ("Stand" / "Last updated") with every change.
The app links to these pages (`LegalConfig` in the game's repository), so their addresses must not change.
