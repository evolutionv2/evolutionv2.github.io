# Alexander Ullrich — personal website

Open this folder in RStudio or Positron. Use R (tested with 4.5) and Quarto CLI (tested with 1.9.38). The current site uses base R at build time. For executable R chunks and optional ORCID updates, run `install.packages(c("knitr","rmarkdown","jsonlite"))` once in R.

## Preview

From the project directory run `quarto preview` or `quarto render`. The latter builds docs/. A local web server is required for full search functionality. Edit the .qmd files, navigation in _quarto.yml, typography and colours in styles.scss and spacing in styles.css. R/build.R draws the decorative simulated curves and formats the bibliography. Do not edit _papers.qmd or images/signals.svg by hand.

## Write a post

Run `Rscript R/new-post.R reporting-delay` in a terminal, or copy posts/thresholds/index.qmd into a new directory under posts/. Write in Markdown. Use a unique directory name, a date such as 2026-12-23 and categories. Remove `draft: true` to include the article. The homepage, blog, category filter, RSS feed and search update on render. Draft source is still visible in a public repository. Never commit private material.

## Publications

The checked-in CSV is a selection of ORCID journal-article records since 2018 with DOIs, including abstracts. To refresh, run `Rscript R/orcid.R` from the root. Review the CSV diff before committing, especially language, duplicates, titles, journal names and DOI choices. Manual CSV edits will be overwritten. Normal builds do not contact ORCID.

## Publish on GitHub Pages

GitHub Pages serves the committed docs/ directory on main. After editing any source, run `quarto render` from the project root and review the result. The post-render script writes docs/.nojekyll. Commit both your source changes and the generated docs/ files, then push to main. Changes to source files alone do not update the public site.

Check the Pages deployment in [Actions](https://github.com/evolutionv2/evolutionv2.github.io/actions) and verify [the homepage](https://evolutionv2.github.io/). The legal notice and privacy information still need the site owner's review.
