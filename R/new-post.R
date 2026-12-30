# Run from the project root, e.g. Rscript R/new-post.R reporting-delay
slug <- commandArgs(TRUE)[1]
stopifnot(!is.na(slug), grepl("^[a-z0-9]+(-[a-z0-9]+)*$",slug))
path <- file.path("posts",slug,"index.qmd")
if (file.exists(path)) stop("Post already exists")
dir.create(dirname(path), recursive = TRUE)
writeLines(c("---",'title: "New post"','description: "One sentence about the post."',
             paste("date:",Sys.Date()),"categories: [Surveillance]","draft: true",
             "---","","Start writing here."),path)
message("Edit ",path," and remove draft: true when ready.")
