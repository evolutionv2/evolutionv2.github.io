# Optional refresh. Review data/publications.csv before committing changes.
id <- "0000-0002-4894-6124"
src <- commandArgs(TRUE)
if (!length(src)) {
  src <- tempfile()
  download.file(paste0("https://pub.orcid.org/v3.0/", id, "/works"), src,
                headers = c(Accept = "application/json"), mode = "wb")
}
works <- jsonlite::read_json(src[1])$group
rows <- lapply(works, function(group) {
  w <- group[["work-summary"]][[1]]
  year <- as.integer(w[["publication-date"]]$year$value)
  if (!length(year) || year < 2018 || w$type != "journal-article") return(NULL)
  doi <- Filter(function(x) x[["external-id-type"]] == "doi",
                group[["external-ids"]][["external-id"]])
  if (!length(doi)) return(NULL)
  data.frame(year, title = w$title$title$value,
             journal = if (is.null(w[["journal-title"]])) "Robert Koch Institute" else w[["journal-title"]]$value,
             doi = doi[[1]][["external-id-value"]])
})
papers <- do.call(rbind, rows)
# Keep English titles in this selection. Exclude early versions and German duplicates.
papers <- subset(papers, !grepl("^(Analyse der|Effekte der|Die Auswirkungen|Krankheitsschwere)",title))
stopifnot(nrow(papers)>0)
write.csv(unique(papers), "data/publications.csv", row.names = FALSE, fileEncoding = "UTF-8")
