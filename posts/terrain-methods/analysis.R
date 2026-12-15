library(terra)
# 需要自行准备 DEM，并核验 CRS 和高程单位
dem <- rast("data/dem.tif")
s <- terrain(dem, "slope", unit="radians")
a <- terrain(dem, "aspect", unit="radians")
plot(shade(s, a, angle=45, direction=315))