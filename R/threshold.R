# Two probability mass functions on the same scale.
k <- 0:32
svg <- '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 395" font-family="Arial,sans-serif" font-size="16"><rect width="100%" height="100%" fill="white"/>'
for (i in 1:2) {
  base <- c(164,344)[i]
  p <- if (i==1) dpois(k,10) else dnbinom(k,mu=10,size=5)
  limit <- c(15,20)[i]
  svg <- c(svg,sprintf('<text x="24" y="%d" font-weight="bold">%s</text>',base-137,c("Poisson","Negative binomial")[i]),
    sprintf('<rect x="%d" y="%f" width="15" height="%f" fill="%s"/>',32+21*k,base-920*p,920*p,ifelse(k>limit,"#101010","#acacac")),
    sprintf('<path d="M24 %d h700 M%d %d v-103" stroke="black"/>',base,50+21*limit,base),
    sprintf('<text x="%d" y="%d">Limit %d</text>',50+21*limit-29,base-111,limit))
}
svg <- c(svg,'<path d="M418 43 V344" stroke="black" stroke-width="2" stroke-dasharray="4 4"/><text x="430" y="58">18 observed</text>',
 sprintf('<text x="%d" y="367" text-anchor="middle">%d</text>',40+21*seq(0,30,5),seq(0,30,5)),
 '<text x="380" text-anchor="middle" y="390">Weekly cases</text></svg>')
writeLines(svg,"posts/thresholds/threshold.svg")
