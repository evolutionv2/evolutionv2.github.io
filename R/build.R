# Runs before Quarto renders. The site builds offline from a reviewed CSV.
p <- read.csv("data/publications.csv", fileEncoding = "UTF-8")
lines <- character()
for (y in sort(unique(p$year), decreasing = TRUE)) {
  a <- p[p$year == y,]
  lines <- c(lines, paste("##", y), "", sprintf(
    "[%s](https://doi.org/%s)  \n*%s*\n", a$title, a$doi, a$journal))
}
writeLines(lines, "_papers.qmd")

# Decorative small multiples of simulated epidemic curves.
set.seed(48)
x <- seq(0, 600, 3)
art <- '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 385">'
for (i in 0:19) {
  base <- 158 + 11*i
  peak <- 355 - i*5 + 15*sin(i/3)
  z <- 85*exp(-((x-peak)/(39+i))^2) + 35*exp(-((x-145-i*3)/49)^2) +
    44*exp(-((x-475+i*2)/38)^2) + 7*sin(x/28+i/5)
  z <- (z + rnorm(length(x),0,2.7))*sin(pi*x/600)^0.6
  if (i==6) z <- z + 94*exp(-((x-peak)/19)^2)
  y <- base-z
  col <- if (i==6) "#000000" else colorRampPalette(c("#aaaaaa","#222222"))(20)[i+1]
  art <- c(art,sprintf('<polyline points="%s" fill="#ffffff" stroke="%s" stroke-width="%s" stroke-linejoin="round"/>',
              paste(x,round(y,1),sep=",",collapse=" "),col,if(i==6) 5 else 1.8))
  if(i==6) art <- c(art,sprintf('<circle cx="%d" cy="%f" r="7" fill="#000000"/>', x[which.min(y)],min(y)))
}
writeLines(c(art,"</svg>"),"images/signals.svg")
source("R/threshold.R")
