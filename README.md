# Cancensus-Workshop-Tutorial

Working with Canadian Census Data in R
Using the cancensus Package
Authors: Jihana Guzman and Filip Stanojcic |  Demonstration area: Kitchener–Cambridge–Waterloo CMA, Ontario
Workshop overview
This short workshop demonstrates how to access 2021 Canadian Census geography and a selected census variable using the R package cancensus, then export the resulting spatial dataset for use in ArcGIS Pro. The example uses census tracts (CTs) within the Kitchener–Cambridge–Waterloo Census Metropolitan Area (CMA).
Learning objectives
•	Install and load cancensus and its supporting R packages.
•	Create and configure a CensusMapper API key.
•	Explore available census datasets, geographic regions and census vectors.
•	Retrieve a selected 2021 Census variable together with census tract geometry.
•	Export the resulting spatial data as an ESRI Shapefile.
Software and requirements
Software/package	Purpose
R	Run the analysis script
RStudio	R development environment
cancensus	Access CensusMapper census data
sf	Spatial data and file export
Install the packages (once) and load them at the start of the session. Package versions can change; record the versions on the computer used for the workshop rather than assuming fixed versions.
install.packages("cancensus")
install.packages("sf")

library(cancensus)
library(sf)

Dataset used in the demonstration
Census product: 2021 Census of Population (CensusMapper dataset code CA21). Study area: Kitchener–Cambridge–Waterloo CMA, Ontario (CMA identifier 35541 in the cancensus region query). Geographic level: Census Tract (CT). Selected variable: v_CA21_554 (Income statistics in 2020 for the population aged 15 years and over in private households).
The query requests simplified vector geography (the cancensus get_census() default resolution) and returns an sf object. The coordinate reference system must be read from the returned object with st_crs(); in this case it is: Geographic coordinate reference system (WGS 84, EPSG:4326), using latitude and longitude in decimal degrees.

 Step-by-step instructions
1. Create a CensusMapper account and configure the API key
The cancensus package accesses census data through CensusMapper. Visit https://censusmapper.ca/, create an account or sign in, open the account menu and copy the API Access key. Keep the key private. Do not include it in a shared script, screenshot, README or submitted data package.
set_cancensus_api_key("YOUR_API_KEY", install = TRUE)

Replace YOUR_API_KEY with your own key. The install = TRUE option stores the key for future R sessions.
  
2. Explore available datasets, regions and vectors
List available census datasets and inspect the 2021 census geography catalogue:
datasets <- list_census_datasets()
View(datasets)

regions <- list_census_regions("CA21")
View(regions)

vectors <- list_census_vectors("CA21")
View(vectors)

The dataset code CA21 selects the 2021 Census. The region list can be searched by name to verify the Kitchener–Cambridge–Waterloo CMA. The vector list provides the variable label and metadata for v_CA21_554. Check this catalogue before interpreting the variable.

3. Retrieve census tract geography and the selected variable
waterloo_census <- get_census(
  dataset = "CA21",
  regions = list(CMA = "35541"),
  vectors = c("v_CA21_554"),
  level = "CT",
  geo_format = "sf"
)

Parameters: dataset = CA21 (2021 Census); regions = CMA 35541 (Kitchener–Cambridge–Waterloo); vectors = v_CA21_554 (selected census variable); level = CT (census tracts); geo_format = sf (return spatial features). Because a vector is supplied, the result includes the selected attribute as well as tract geometry. If vectors is omitted, cancensus retrieves geography without census variables. 
4. Export the data for GIS
Check the current working directory so you know where the exported files will be saved:
getwd()

Export as an ESRI Shapefile:
st_write(
  waterloo_census,
  "waterloo_census_2021.shp",
  delete_dsn = TRUE
)

The shapefile consists of several companion files (commonly .shp, .shx, .dbf and .prj). Keep them together in the same folder. Add the .shp file to ArcGIS Pro using Map > Add Data. 
Expected outputs and interpretation
•	An R sf object named waterloo_census containing Kitchener–Cambridge–Waterloo CMA census tract geometries and the selected v_CA21_554 attribute.
•	waterloo_census_2021.shp plus its associated sidecar files.
The selected variable can be explored or mapped by census tract in GIS. Read the full vector label, universe, reference period, and unit in the cancensus vector catalogue before interpreting the values. Census tract values describe statistical areas; they do not represent individual households or precise locations.
Common problems and troubleshooting
Problem	What to check
API/authentication error	Check that the API key was copied correctly and configured in the current R environment. Never share the key.
Zero features returned	Check the region name and full CMA identifier (35541), dataset code (CA21), and geographic level (CT). Confirm the region in list_census_regions().
Variable not found	Check the exact vector ID in list_census_vectors("CA21").
Cannot plot an empty object	An empty result has no valid bounding box. Resolve the query returning zero features before plotting or exporting.
Cannot find exported file	Run getwd() to locate the working directory. Use an absolute file path if you want to save to a specific folder.
References and resources
•	CensusMapper. https://censusmapper.ca/
•	MountainMath. cancensus package documentation. https://mountainmath.github.io/cancensus/index.html
•	Statistics Canada. 2021 Census - Reference guides. https://www12.statcan.gc.ca/census-recensement/2021/geo/ref/guide/index2021-eng.cfm?year=21
•	Government of Canada. 2021 Census – Boundary files (Open Government Licence – Canada). https://open.canada.ca/data/en/dataset/ef70dc3b-1069-4037-9bce-61f47e628a1d
