# Alexander Ullrich — personal website

Open this folder in RStudio or Positron. Use R (tested with 4.5) and Quarto CLI (tested with 1.9.38). The current site uses base R at build time. For executable R chunks and optional ORCID updates, run `install.packages(c("knitr","rmarkdown","jsonlite"))` once in R.

## Preview

From the project directory run `quarto preview` or `quarto render`. The latter builds _site/. A local web server is required for full search functionality. Edit the .qmd files, navigation in _quarto.yml, typography and colours in styles.scss and spacing in styles.css. R/build.R draws the decorative simulated curves and formats the bibliography. Do not edit _papers.qmd or images/signals.svg by hand.

## Write a post

Run `Rscript R/new-post.R reporting-delay` in a terminal, or copy posts/thresholds/index.qmd into a new directory under posts/. Write in Markdown. Use a unique directory name, a date such as 2026-12-23 and categories. Remove `draft: true` to include the article. The homepage, blog, category filter, RSS feed and search update on render. Draft source is still visible in a public repository. Never commit private material.

## Publications

The checked-in CSV is a selection of ORCID journal-article records since 2018 with DOIs, including abstracts. To refresh, run `Rscript R/orcid.R` from the root. Review the CSV diff before committing, especially language, duplicates, titles, journal names and DOI choices. Manual CSV edits will be overwritten. Normal builds do not contact ORCID.

## Review and publish

1. Confirm the wording, personal details, blog example, project roles, short CV and slides. Complete legal.qmd and contact.qmd before publishing. Replace alexander-ullrich.pdf when editing the CV. To recreate it, print the rendered CV from a browser to A4 PDF, hiding the download link and navigation.
2. Create the GitHub repository evolutionv2/evolutionv2.github.io. In Settings → Pages select GitHub Actions. If you choose a project repository instead, adjust website.site-url in _quarto.yml to include its path.
3. Commit the source including .github/workflows/pages.yml and push to main. Each push publishes the rendered _site folder. The workflow can also be started in Actions. Check the first deployment, search, feed and download at https://evolutionv2.github.io/.
4. The bundled preview is for local review. Only the project source belongs in the repository.
