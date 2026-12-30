# Tell GitHub Pages to serve the pre-rendered Quarto site without Jekyll.
stopifnot(file.exists("docs/index.html"),file.create("docs/.nojekyll"))
