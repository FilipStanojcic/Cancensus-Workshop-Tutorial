# cancensus Tutorial Workshop
# Jihana Guzman and Filip Stanojcic

install.packages("cancensus")
install.packages("sf")

library(cancensus)
library(sf)

# Query available census datasets
datasets <- list_census_datasets()
View(datasets)

# Query and view available census regions in the 2021 Canadian Census
regions <- list_census_regions("CA21")
View(regions)

# Query and view available census regions in the 2021 Canadian Census
vectors <- list_census_vectors("CA21")
View(vectors)

# Retrieve desired census tract region and vectors
waterloo_census <- get_census(
  dataset = "CA21",
  regions = list(CMA = "35541"),
  vectors = c("v_CA21_560", "v_CA21_251"),
  level = "CT",
  geo_format = "sf",
)

# Identify your working directory to determine where output will export
getwd()

# Identify the coordinate system used
st_crs(waterloo_census)

# Export created census dataset as a shapefile
st_write(
  waterloo_census,
  "waterloo_census_2021.shp",
  delete_dsn = TRUE
)

View(waterloo_census)
