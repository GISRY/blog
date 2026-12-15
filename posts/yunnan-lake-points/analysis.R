library(sf)
library(ggplot2)
# 近似位置及合成指标，非实测数据
d <- data.frame(lon=c(102.77, 103.00, 102.89, 102.77, 102.72),
                lat=c(24.94, 24.93, 24.56, 24.35, 24.15),
                index=c(.56,.68,.72,.51,.47))
p <- st_as_sf(d, coords=c("lon","lat"), crs=4326)
ggplot(p) + geom_sf(aes(color=index)) +
  scale_colour_viridis_c() + theme_minimal()