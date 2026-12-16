# Working with Canadian Census Data Using cancensus

## 1. Project Description

This data package accompanies the tutorial `Handout.pdf` *Working with Canadian Census Data in R Using the cancensus Package*. It demonstrates how to retrieve Canadian census data using R and the `cancensus` package, explore census geographic regions and variables, and export spatial data for use in GIS software such as ArcGIS Pro.

The tutorial uses the 2021 Canadian Census for the Kitchener–Cambridge–Waterloo Census Metropolitan Area (CMA), Ontario, Canada.

## 2. Folder Contents

`scripts/cancensus_tutorial.R` | R script containing the commands used to install and load packages, configure the API key, explore census data, retrieve census tract information, and export the results.

`outputs/waterloo_census_2021.shp` | Shapefile containing census tract geometries and associated census attributes.

`outputs/waterloo_census_2021.shx` | Shapefile index file, required to access the geometry efficiently.

`outputs/waterloo_census_2021.dbf` | Attribute table containing census information and geographic identifiers.

`outputs/waterloo_census_2021.prj` | Projection information describing the coordinate reference system.

## 3. Data Source

The census data was retrieved using the R package `cancensus`, which accesses Canadian census data through CensusMapper.

- Original data producer: Statistics Canada
- Data provider: CensusMapper
- R package: `cancensus`
- Census year: 2021
- Dataset identifier: CA21
- Geographic region: Kitchener–Cambridge–Waterloo CMA (35541)
- Geographic level: Census Tract (CT)

Sources:
- CensusMapper: https://censusmapper.ca/
- cancensus documentation: https://mountainmath.github.io/cancensus/
- Statistics Canada 2021 Census Boundary Files: https://open.canada.ca/data/en/dataset/ef70dc3b-1069-4037-9bce-61f47e628a1d

## 4. Coordinate Reference System and Spatial Resolution

- Coordinate Reference System: WGS 84 (EPSG:4326)
- Coordinate system: Geographic
- Units: Decimal degrees (latitude and longitude)

The data consists of vector polygons rather than raster cells, so raster cell size does not apply. Census tract boundaries are intended for statistical and geographic analysis, rather than precise property or engineering measurements.

## 5. Key Attributes

The dataset contains geographic identifiers, census tract names, spatial geometry, and the selected census variable.

The selected census variable is `v_CA21_554`. Its full description and measurement units are provided in the cancensus census vector catalogue.

Other fields include geographic identifiers and spatial attributes supplied with the census data.

## 6. Processing Notes

The census data was retrieved directly through the `get_census()` function in the `cancensus` package.

The query used:
- Dataset: `CA21`
- CMA identifier: `35541`
- Geographic level: `CT`
- Census vector: `v_CA21_554`
- Output format: `sf`

The resulting spatial data was exported using the `st_write()` function from the `sf` package into Shapefile format.

No additional clipping, reclassification, or anonymization was performed.

## 7. License and Permissions

The original 2021 Census boundary data is provided by Statistics Canada under the Open Government Licence – Canada.

Source: https://open.canada.ca/en/open-government-licence-canada

The census data was retrieved through CensusMapper and the `cancensus` package. Users should also consult CensusMapper's terms and the package documentation when redistributing retrieved or processed data.

The R script is provided for educational and reproducibility purposes. Each user must obtain their own CensusMapper API key. API keys should never be included in shared scripts or files.

## 8. Reproducing the Tutorial

1. Install R and RStudio.
2. Install the required R packages: `cancensus`, `sf`.
3. Create a CensusMapper account and obtain an API key.
4. Configure the API key using `set_cancensus_api_key()`.
5. Run `scripts/cancensus_tutorial.R`.
6. The census data will be retrieved and can be exported into your working directory.

Refer to the accompanying tutorial handout for detailed instructions.
