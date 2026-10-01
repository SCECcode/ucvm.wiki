### Model Names and Abbreviations
CVM names and naming conventions within UCVM can be confusing, largely because the CVM model names and abbreviations have changed during UCVM development, and there is not consistent use throughout the software and documentation. 

UCVM users need to know the velocity model of interest, and then the abbreviation that UCVM uses to refer to the CVM of interest. The following tables briefly describes the standard CVM models available through UCVM, and the abbreviation used by the UCVM software to refer to each model.

Model Name | Description | UCVM Abbreviation |Size
-----------|-------------|-------------------|-----
San Jacinto Fault Zone  | Vp/Vs tomography in the southern California plate boundary region using body- and surface-wave traveltime data | sjfz | 12M
UW Parkfield | 3D tomographic inversion for crustal structure (Vp and Vs) in the greater Parkfield region | uwpkfcvm | 5.3M 
UW San Francisco Bay | 3D tomographic inversion for crustal structure (Vp and Vs) in SF bay region| uwsfbcvm | 864K
UW Statewide | 3D tomographic inversion model of the P wave velocity structure (Vp) of all of California | uwlinca | 700K
CANVAS     | An adjoint waveform tomography model of California and Nevada | canvas | 39M
USGS San Francisco Bay | A detailed and a regional domain covering SF and central California | sfcvm | 2.9G
CVM-H      | Southern California Velocity Model developed by Harvard Structural Geology Group with optional geotechnical layer | cvmh | 1.6G
CVM-S4     | Southern California Velocity Model developed by SCEC, Caltech, USGS Group with geotechnical layer | cvms | 326M
CVM-S4.26  | Tomography improved version of CVM-S4 with no geotechnical layer but has an optional Ely-Jordan GTL | cvms5 | 1.2G
CVM-S4.26.M01 | CVM-S4.26 with added geotechnical layer | cvmsi | 1.6G
USGS Bay Area* | USGS developed San Francisco and Central California velocity model (deprecated) | cencal | 17M
CCA06 | Central California Area Velocity Model at iteration 6 with an optional Ely-Jordan GTL | cca | 1.1G
CS17.3 | CyberShake Study 17.3 Central California Velocity Model with an optional Ely-Jordan GTL (cca,cvms,cencal,1d) | cs173 | 72G
CS17.3-H | CyberShake Study 17.3 Central California Velocity Model integrated with Harvard group's Santa Maria and San Joaquin Basin Models with an optional Ely-Jordan GTL | cs173h | 72G
CS248 | CyberShake Study 24.8 Northern California Velocity Model (sfcvm,cca,sf1d,smoothing) | cs248 | 394G
Albacore | Albacore Southern California off-shore Velocity Model | albacore | 2.3M
IVLSU | SSIP Imperial Valley Velocity Model developed by LSU | ivlsu | 1M
CVLSU | SSIP Coachella Valley Velocity Model developed by LSU | cvlsu | 1M
WFCVM | Wasatch Front Community Velocity Model(UTAH) | wfcvm | 50M
CVMHLABN | CVMH Los Angeles Basin Velocity Model | cvmhlabn | 1.6G
CVMHSGBN | CVMH San Gabriel Valley Basin Velocity Model | cvmhsgbn | 1.4G
CVMHVBN | CVMH Ventura Basin Velocity Model | cvmhvbn | 1.5G
CVMHIBBN | CVMH Inner Borderland Basin Velocity Model | cvmhibbn | 2.1G
CVMHRBN | CVMH Ridge Basin Velocity Model | cvmhrbn | 1.4G
CVMHSBBN | CVMH San Bernardino Basin Velocity Model | cvmhsbbn | 1.3G
CVMHSBCBN | CVMH Santa Barbara Channel Basin Velocity Model | cvmhsbcbn | 1.6G
CVMHSMBN | CVMH Santa Maria Basin Velocity Model | cvmhsmbn | 1.6G
CVMHSTBN | CVMH Salton Trough Basin Velocity Model | cvmhstbn | 2.5G
SJQBN | San Joaquin Basin Velocity Model | jsqbn | 4.4M 
MUSCALNC | Multi-Scale Statewide California Velocity Model | muscalnc | 1.4G 
SHAKEOUT2 | ShakeOut 2.0 Velocity Model | shakeout2 | 841M 
Modified Hadley Kanamori 1D  | Southern California regional 1D model based on Hadley-Kanamori model | 1d | 8K
Northridge Region 1D | Los Angeles Region 1D model used in SCEC Broadband Platform | bbp1d | 1K
Sierra Foothills 1D | SFCVM Sierra Foothill 1D model used in Cybershake 24.8 | sf1d | 1K

This table shows the standard scientific name for each model (on the left), and the model abbreviations 
used by UCVM in column 2. It is the abbreviation listed in column 2 that is used to specify the model 
of interest when calling UCVM. The sections below describe each of these registered models.

### UCVM Model Coverage Regions in KML Format
A KML file that can display the UCVM model regions is avialable here:
* [UCVM v25.7.0 Coverage Regions KML File](https://g-3a9041.a78b8.36fe.data.globus.org/ucvm/v25_7/UCVM_Coverage_Regions_v25_7.kml)

### Map Regions

[<img src="https://github.com/sceccode/ucvm/wiki/images/ucvm_logo.png"  width="700" height="700" />](https://github.com/sceccode/ucvm/wiki/images/ucvm_logo.png)


Map shows coverage region for California CVMs registered into UCVM.  Ordered from north to south and right to left.
Coverage region for UCVM 2D maps (large red rectangle) overlayed upon regions of various California 3D velocity models
(CANVAS: green rectangle, 
UW statewide: large spring green rectangle,
Wasatch front Utah: small pink rectangle to the right,
CS248 Cypershake Study's Tiled Velocity Model: large pink rectangle
CVM-H high resolution: small spring green square,
CVM-H low resolution: larger spring green square,
CS17.3, CS17.3-H: large orange rectangle,
CVM-H San Joaquin Basin Model: small orange long rectangle,
USGS High Resolution Bay Area: small teal rectangle,
USGS Low Resolution Bay Area: large teal rectangle,
UW San Francisco Bay: large red square,
CCA 06: orange rectangle in the mid state ,
CVM-S4.26, CVM-S4.26M01: large yellow rectangle,
CVM-S4: navy,
CVM-S4 geotechnical regions: navy polygons,
CVM-S4.26, CVM-S4.26M01: large yellow rectangle,
CVM-H Santa Maria Basin: small navy square,
CVM-H Ridge Basin: small red square,
Albacore: irregular mustard green,
CVM-H Santa Barbara Channel Basin: spring green square,
CVM-H Ventura Basin: navy square,
San Jacinto Fault Zone: large black square,
CVM-H San Gabriel Basin: small teal rectangle,
CVM-H LA Basin: small yellow square,
CVM-H Inner Borderland Basin: large bright green square,
CVM-H Santa Bernardino Basin: small red square,
SSIP Coachella Valley: small dark red square,
CVM-H Salton Trough Basin: large white square,
SSIP Imperial Valley: small green rectangle
)

### Adding SCEC Geotechnical Layers (GTL) and Query Models

| Model Name                                 | Valid to add Ely-GTL                                                     | Original Model Query Mode (Depth or Elevation) | UCVM Abbreviation |
|--------------------------------------------|-------------------------------------------------------------------------|-------------------------------------------------|-------------------|
| Albacore | No - GTL was not intended for use in ocean regions | Depth below ground on land (+), on water (*) | alba |
| CVM-H v15.1 | Yes – Turn on GTL using flag in model data directory | Elevation above/below (+/-) sea level | cvmh |
| CVM-S4 | No – Model has borehole-based GTL | Depth below ground (+) | cvms |
| CVM-S4.26 | Yes – Turn on GTL using flag in model data directory | Depth below ground (+) | cvms5 |
| CVM-S4.26.M01 | No – Model uses cvm-s4 gtl | Depth below ground (+) | cvmsi |
| CCA06 | Yes – Turn on GTL using flag in model data directory | Depth below ground (+) | cca |
| CS17.3 | No – Model uses CVM-S4.26.M01 which has a GTL | Depth below ground (+) | cs173 |
| CS17.3-H | No – Model is based on CCA with GTL added, so GTL was already added | Depth below ground (+) | cs173h |
| CS18.8 | No – Model is based CCA06 with GTL and CVM-S4.26.M01 with already have GTLs | Depth below ground (+) | cs188 |
| San Jacinto Fault Zone | No??? | Depth below ground (+) | sjfz |
| UW Parkfield | No??? | Depth below sea level (+) | uwpkfcvm |
| UW San Francisco Bay | No??? | Depth below sea level (+) | uwsfbcvm |
| UW Statewide | No??? | Depth below sea level (+) | uwlinca |
| CANVAS | No??? | Depth below ground on land(+), on water by sea level(+) | canvas |
| USGS San Francisco Bay | No??? | Depth below ground (+) | sfcvm |
| CS248 | YES - Model is based on sfcvm, CCA06(GTL disabled) and sf1d | Depth below ground (+) | cs248 |
| IVLSU | No??? | Depth below ground (+) | ivlsu |
| CVLSU | No??? | Depth below ground (+) | cvlsu | 
| WFCVM | No??? | Depth below ground (+) | wfcvm | 
| CVMHLABN | No??? | Depth below ground (+) | cvmhlabn | 
| CVMHSGBN | No??? | Depth below ground (+) | cvmhsgbn | 
| CVMHVBN | No??? | Depth below ground (+) | cvmhvbn | 
| CVMHIBBN | No??? | Depth below ground (+) | cvmhibbn | 
| CVMHRBN | No??? | Depth below ground (+) | cvmhrbn | 
| CVMHSBBN | No??? | Depth below ground (+) | cvmhsbbn | 
| CVMHSBCBN | No??? | Depth below ground (+) | cvmhsbcbn | 
| CVMHSMBN | No??? | Depth below ground (+) | cvmhsmbn | 
| CVMHSTBN | No??? | Depth below ground (+) | cvmhstbn | 
| USGS Bay Area Velocity Model 0.8.3** | No – Model has GTL | Elevation above/below (+/-) sea level | cencal |
| Southern California 1D | No | Depth below ground (+) | 1d |
| Northridge Region 1D | No | Depth below ground (+) | bbp1d |
| Sierra Foothills 1D | No | Depth below ground (+) | sf1d |


* see [[Model-specific Notes|Model-specific-Notes]] for details
* ** not supported 

### Details about Specific Models
Please see the [[Model-specific Notes|Model-specific-Notes]] for information about specific models,
and differences between models, registered into UCVM.
