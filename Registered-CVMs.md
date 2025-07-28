### Model Names and Abbreviations
CVM names and naming conventions within UCVM can be confusing, largely because the CVM model names and abbreviations have changed during UCVM development, and there is not consistent use throughout the software and documentation. 

UCVM users need to know the velocity model of interest, and then the abbreviation that UCVM uses to refer to the CVM of interest. The following tables briefly describes the standard CVM models available through UCVM, and the abbreviation used by the UCVM software to refer to each model.

Model Name | Description | UCVM Abbreviation |Size
-----------|-------------|-------------------|-----
San Jacinto Fault Zone  | Vp/Vs tomography in the southern California plate boundary region using body- and surface-wave traveltime data | sjfz | 12M
UW San Francisco Bay | 3D tomographic inversion for crustal structure (Vp and Vs) in SF bay region| uwsfbcvm | 864K
UW Statewide | 3D tomographic inversion model of the P wave velocity structure (Vp) of all of California | uwlinca | 700K
CANVAS     | An adjoint waveform tomography model of California and Nevada | canvas | 39M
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
Modified Hadley Kanamori 1D  | Southern California regional 1D model based on Hadley-Kanamori model | 1d | 8K
Northridge Region 1D | Los Angeles Region 1D model used in SCEC Broadband Platform | bbp1d | 1K
Sierra Foothills 1D | SFCVM Sierra Foothill 1D model used in Cybershake 24.8 | sf1d | 1K

This table shows the standard scientific name for each model (on the left), and the model abbreviations 
used by UCVM in column 2. It is the abbreviation listed in column 2 that is used to specify the model 
of interest when calling UCVM. The sections below describe each of these registered models.

### UCVM Model Coverage Regions in KML Format
A KML file that can display the UCVM model regions is avialable here:
* [UCVM v22.7.0 Coverage Regions KML File](https://g-c662a6.a78b8.36fe.data.globus.org/ucvm/v22_7/UCVM_Coverage_Regions_v22_7.kml)
* [XXX UCVM v25.7.0 Coverage Regions KML File](https://g-c662a6.a78b8.36fe.data.globus.org/ucvm/v25_7/UCVM_Coverage_Regions.kml)

### Map Regions

[<img src="https://github.com/sceccode/ucvm/wiki/images/ucvm_logo.png"  width="700" height="700" />](https://github.com/sceccode/ucvm/wiki/images/ucvm_logo.png)

Map shows coverage region for California CVMs registered into UCVM.
Ordered from Top to bottom.
Coverage region for UCVM 2D maps (yellow) overlayed upon regions of various California 3D velocity models 
(CVM-S4: red,
 CVM-S4 geotechnical regions: red polygons,
 CVM-H high resolution: small light blue square,
 CVM-H low resolution: larger light blue square,
 USGS High Resolution Bay Area: small white rectangle,
 USGS Low Resolution Bay Area: large white rectangle,
 CVM-S4.26, CVM-S4.26M01: green,
 CCA 06: small yellow, 
 CS17.3, CS17.3-H: large orange rectangle,
 Havard San Joaquin Basin Model: small orange rectangle,
 Havard Santa Maria Basin Model: orange square,
 CS18.5 Cypershake Study's Tiled Velocity Model: blue) 

### Details about Specific Models
Please see the [[Model-specific Notes|Model-specific-Notes]] for information about specific models,
and differences between models, registered into USC.
