## Example script for managing raster-to-polygon transformations

list.files()

library(terra)
library(sf)
bii <- rast("lbii.asc")
ncell(bii) # number of raster cells
#bii_poly <- as.polygons(bii,
#                        round = F) # Doesn't work, too large, but we can subset the original bii object

COLbound <- vect("Colombia Shapefile/col_admbnda_adm0_mgn_itos_20200416.shp") # importing Colombia Boundaries to trim raster file layers

bii_trim <- crop(bii, COLbound, mask = T)

bii_trim_poly <- as.polygons(bii_trim,
                             round = F)

COLbound_poly <- as.polygons(COLbound)

bii_trim_sf <- st_as_sf(bii_trim_poly)
COLbound_sf <- st_as_sf(COLbound_poly)

save.image("bii_trans.Rdata")

library(ggplot2)
ggplot(bii_trim_sf) + geom_sf(aes(fill = lbii, color = lbii))


bii_sf$geometry

ggplot(COLbound_sf) + geom_sf()
