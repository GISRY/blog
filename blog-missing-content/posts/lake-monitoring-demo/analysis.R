library(ggplot2)
d <- data.frame(site=LETTERS[1:4], value=c(2,3,4,5))
mean(d$value)
sd(d$value)
ggplot(d, aes(site, value)) +
  geom_col(fill="#267f76") + theme_minimal()