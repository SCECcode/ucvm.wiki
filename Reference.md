1. [UCVM Executables](#executables)
2. [Query Return Parameters](#parameters)
3. [Manual Pages](#ManualPages)
4. [C API](#api)
5. [Tests](#tests)
6. [Models](#models)

## Executables
* basin_query
* basin_query_mpi
* basin_query_mpi_complete
* ecoalesce
* ecompact
* grd2etree
* grd_query
* mesh_check
* mesh_op
* mesh_strip_ijk
* patchmodel
* ssh_generate
* ssh_merge
* ucvm2mesh
* ucvm2mesh_mpi
* ucvm2mesh_mpi_layer
* ucvm2etree
* ucvm2etree_extract_MPI
* ucvm2etree_merge_MPI
* ucvm2etree_sort_MPI
* ucvm_query
* vs30_query
* vs30_query_mpi


# Utilities
# Api
# Tests
# Models

## Standard Models and Maps
The following California velocity models packages are included as part of a standard UCVM installation.  Each model is assigned an abbreviation, and these abbreviations are used to specify the models when making UCVM queries. The model abbreviations used by UCVM are defined in following tables:

Model Name | Description | UCVM Abbreviation | Size
-----------|-------------|-------------------|------
CVM-H v15.1     | Southern California Velocity Model developed by Harvard Structural Geology Group with optional geotechnical layer | cvmh | 1.6G 
CVM-S4     | Southern California Velocity Model developed by SCEC, Caltech, USGS Group with geotechnical layer | cvms | 326M
CVM-S4.26  | Tomography improved version of CVM-S4 with optional geotechnical layer(Ely-Jordan GTL, default is off)| cvms5 | 1.2G
CVM-S4.26.M01 | CVM-S4.26 with added geotechnical layer | cvmsi | 1.6G
CCA06 | Central California Velocity Model with optional geotechnical layer (Ely-Jordan GTL, default is off) | cca | 9.2G
CS17.3 | Cypershake study 17.3 Central California Velocity Model and optional geotechincal layer (Ely-Jordan GTL, default is off) | cs173 | 72G
CS17.3-H | Cypershake study 17.3 Central California Velocity Model with San Joaquin and Santa Maria Basins data from Havard's group and optional geoptechnical layer (Ely-Jordan GTL, default is off) | cs173h |72G
USGS Bay Area Velocity Model 0.8.3| USGS developed San Francisco and Central California velocity model | cencal | 17G
Albacore | Albacore California off-shore Velocity Model | albacore | 2.3M
IVLSU | SSIP Imperial Valley Velocity Model developed by LSU | ivlsu | 1M
CVLSU | SSIP Coachella Valley Velocity Model developed by LSU | ivlsu | 1M
WFCVM | Wasatch Front Community Velocity Model | wfcvm | 50M
Southern California 1D  | Modified Hadley Kanamori 1D model based on Hadley-Kanamori model | 1d | 8k
Northridge Region 1D | Los Angeles Region 1D model used in SCEC Broadband Platform | bbp1d | -

A state-wide California standard topography map is distribued with UCVM. This is a statewide
topography map, that also includes statewide Vs30 values, combined into an etree structure.

Toopgrahy and Vs30 Map Name | Description | UCVM Abbreviation
----------------------------|-------------|------------------
USGS NED DEM and Wills-Wald Vs30, 2015| California elevation and Vs30 data in etree format | ucvm
USGS NED DEM and Wills-Wald Vs30, 2006 | Utah elevation and Vs30 data in etree format | ucvm_utah

## Earlier UCVM Publications
The following documents provide overview of the UCVM software and it's use.
1. [SRL UCVM Article](https://pubs.geoscienceworld.org/ssa/srl/article/88/6/1539-1552/353986)
2. [Article with Overivew of UCVM](http://hypocenter.usc.edu/research/ucvmc/pubs/Small_et_al_UCVM_Jan_2015.pdf)

## Frequently Asked Questions
1. [UCVM FAQ](https://strike.scec.org/scecpedia/UCVM_FAQ)

## Earlier versions of UCVM
Links to the previous release of UCVM is posted here. For C-language UCVM users, we recommend working with the current version v21.10.0
1. [UCVM Users Guide on SCEC wiki](https://strike.scec.org/scecpedia/UCVM_Users_Guide)
2. [UCVM C-language Users Guide](https://strike.scec.org/scecpedia/UCVMC)