## UCVM Model Coverage Regions in KML Format
A KML file that can display the UCVM model regions is avialable here:
* [UCVM v25.7.0 Coverage Regions KML File](https://g-3a9041.a78b8.36fe.data.globus.org/ucvm/v25_7/UCVM_Coverage_Regions_v25_7.kml)
* [UCVM v22.7.0 Coverage Regions KML File](https://g-3a9041.a78b8.36fe.data.globus.org/ucvm/v22_7/UCVM_Coverage_Regions_v22_7.kml)

## Differences Between UCVM Models
UCVM is designed to present a standard interface to a variety of veloicty models. 
The velocity models registered into UCVM have been developed independently and they 
differ in many respects. UCVM tries to provide a standard access to these models, 
which may facilitate comparisons between them. However, often detailed information 
about how the original models are defined and constructed is required to properly 
interpret the information provided by them. The fact that the models have quite 
different characteristics may introduce unexpected results for some applications. 

In the sections below, we try to describe unique 
characteristics of the each velocity model, to help users avoid mis-interpreting 
results from UCVM.

The details about each model are typically provided in the associated peer reviewed 
publication. A list of these publications is given in the UCVM README. The following
section identifies issues that should be considered when interpretting a model and 
the properties returned by UCVM.

1. Is the original model defined as a flat model, or does it include topography?
2. What are the model volume dimensions, including the depth of the model. Does the 
model include a default background model, or does it return no data, when queried 
outside its defined region.
3. What material properties (e.g. Vp, Vs, density) were determined by the developers,
and which properties are scaled from the original properties.
4. Is the model defined for a solid volume, or does it leave information undefined in 
parts of its defined volume?
5. Does the model have its own query interface, and if so, does the original interface
provide information that is not returned by the UCVM standard query interface.
6. Is it reasonable to modify the surface properties of the model with a Vs30-based 
geotechnical layer algorithm, like the Ely/Jordan GTL method implemented in UCVM?
7. Does the model have an optional Geotechnical layer, to restore low Vs values near 
the surface. If so, at what depth does the model merge the GTL values with the main model.
8. If the model is defined on a discritized mesh, are the returned values interpolated?
9. Are the material properties interpolated, or returned without interpolation?

Details about models are provided in their associated papers, and in the sections below. 
Additional model specific descriptions are included in the [[GTL-Testing]] part of this wiki,
which include test plots that show specific test queries to determine how specific models 
behave through using various UCVM query options.

If you cannot find the answers to these questions about specific UCVM models, please
contact us at software@scec.org and we will try to help answer questions about specific 
UCVM models, based on our experience working with the models registered into UCVM.

## Removing or Adding Elevation
UCVM provides query by elevation and query by depth options. Query by depth is the default,
and depth is a positive number below ground level. Query by elevation is relative to 
mean sea level, with positive above sea level and negative below sea level.

Digital elevations models are used to support the query by elevation capabilities. UCVM
has an embedded digital elevation model (DEM) that is uses to determine the elevation of 
any given lat,lon. This include bathemetry information for off-shore points. In some case,
including CVM-H, the CVM-H basins, Cencal, Imperial, and Coachella models, they provide 
their own digital elevation model. There can be slight differences between the UCVM DEM
and the native DEM. This can lead to small discrpencies for queries returned by UCVM and 
the native model query interface.

Models with query by elevation will typically return Vs=0 for regions that are below sea level,
but above ground level, indicating that the query is in water.

## Model Configuration files
UCVM defines a configuration file for each registered model. The model configuration files
are collected in the installation directory in UCVM/model/model_abbreviation/model_name.conf
(e.g. UCVM/model/1d/1d.conf)

Users can examine these .conf files to determine basic information about a model. In most cases,
these model configuration files are static, and should not be modified by the user. In a few cases,
such as bbp1d.conf file, there are user configuration options in the bbp1d.conf file (specifically
a flag to specify whether the model should be delivered with interpolation).

The parameters that can be set in the ucvm.conf and in the model specific model.conf files 
typically include whether the model will including a Ely/Jordan GTL and whether the model will
include a default background model. 

The Ely/Jordan GTL can be added by modifying the model.conf file, or on the ucvm_query command
line. These two methods of adding the GTL are equivalent. The depth at which the Vs30 values 
are merged into the models Vp and Vs values is dependent on the model. In some modeles, like 
CVM-H, the default merge depth is 350 meters. For other models including CCA, and CVMS5, these 
models are coarser, so the merge depth is 500m. Please note that the rho values are modified by
the Ely/Jordan method, but they are not merged into the native model values smoothly. The 
Ely/Jordan values are just replaced by the original values at the merge depth.

## CVM-H
Southern California Velocity Model developed by Harvard Structural Geology Group with optional
geotechnical layer (abbr:cvmh)[1.5G]. 

This velocity model describes seismic P- and S-wave velocities and densities, and is 
comprised of basin structures embedded in tomographic and teleseismic crust and upper mantle 
models. This latest release of the CVM-H (15.1.1) represents the integration of various model 
components, including fully 3D waveform tomographic results

CVM-H has its own digital elevation model and it was designed to query by elevation. The UCVM
interface provides query by depth capabilities for this model.

CVM-H model properties are returned without interpolation. This means the vertical resolution
of the model can be seen in vertical profiles are stair step-shaped changes in the Vs, Vp, and
rho properties. 

CVM-H default configuration is to provide no geotechnical layer, and no background model. 
These can be added by modifying the configuration file in model/config directory. If a GTL 
is added, it applies a Vs30 GTL and smooths it with the underlying CVM-H properties at 350m.
The GTL values used are based on CVM-S4 which are known for really good near surface properties
for regions, ie. LA area and Salton sea.

reference: Shaw, J. H., et al. (2015), Unified structural representation of the southern California crust and upper mantle, Earth Planet. Sci. Lett., 415, 1–15, doi:10.1016/j.epsl.2015.01.016

Various iterative improvements of CVM-H in SCEC reports,
  https://files.scec.org/s3fs-public/reports/2010/10083_report.pdf
  https://files.scec.org/s3fs-public/reports/2010/10081_report.pdf
  https://files.scec.org/s3fs-public/reports/2011/11091_report.pdf
  https://files.scec.org/s3fs-public/reports/2012/64bd7f4198f8ba359b8790b1c920406d/12124_report.pdf
  https://files.scec.org/s3fs-public/reports/2012/ca7d318eaa938b26dee3b5014e7c7c1f/12106_report.pdf
  https://files.scec.org/s3fs-public/reports/2012/2604212aaefed03c88f6e4f702ad4d4c/12037_report.pdf
  https://files.scec.org/s3fs-public/reports/2013/ab972db2744311e3693aca63dbaf3b0e/13013_report.pdf
  https://files.scec.org/s3fs-public/15029report.pdf

### Embedded LA basin 

The exact coordinate for higher resolution LA basin in UTM Zone 11, NAD 27 coordinates are:
  Origin(NW)   : 371053.25 3774000 (-119.322991 / 33.013591)
  NE-Corner    : 417052.25 3774000 (-117.257011 / 33.034954)
  SW-Corner    : 371053.25 3725250 (-119.371155 / 34.770882)

This is the area where the coverage of raw data from oil wells and seismic reflection derived stacking velocities warranted development of a higher resolution grid.

## CVM-S4
Southern California Velocity Model developed by SCEC, Caltech, USGS Group with geotechnical 
layer (abbr:cvms) [50M].

CVM-S4 is a three-dimensional (3D) seismic velocity model of southern California developed by the Southern California Earthquake Center. The model consists of detailed, rule-based representations of the major southern California basins (Los Angeles basin, Ventura basin, San Gabriel Valley, San Fernando Valley, Chino basin, San Bernardino Valley, and the Salton Trough), embedded in a 3D crust over a variable depth Moho. Outside of the basins, the model crust is based on regional tomographic results. The model Moho is represented by a surface with the depths determined by the receiver function technique. Shallow basin sediment velocities are constrained by geotechnical data. CVM-S4 updates earlier versions of the model by determine upper mantle seismic velocity heterogeneities below Southern California from the inversion of teleseismic travel-time residuals. Teleseismic P-wave arrival times are obtained from three temporary passive experiments and Southern California Seismic Network (SCSN) stations, producing good raypath coverage. The inversion model element spacing is 20 km. S-wave velocities are determined from laboratory Vp/Vs ratios. The most prominent features imaged in the results are high P-wave velocities (+3%) in the uppermost mantle beneath the northern Los Angeles basin, and  high-velocity anomaly (+3%) to depths of 200 km beneath the Transverse Ranges, crosscutting the San Andreas fault. It incorporates the upper mantle seismic velocity heterogeneities into the SCEC Southern California reference seismic velocity model.

This is the best available version of the rule-based SCEC southern 
California velocity model. SCEC produced several iteration of this model from about 1995-2004.
The later version are considered improvements on previous versions of the SCEC CVM models, so 
this replaces earlier version. The version available through UCVM contains all available code 
fixes that have been added to the model since its release in 2004.

This model provides two regions that define a geotechnical layer (GTL), the return low Vs 
values, in the top 300m (Vp 200m). These are polygon regions, as shown in the coverage maps, that provide 
GTL information Los Angeles region and in the Salton Sea area.

More information about the SCEC CVM-S4 is available on a SCEC Website at:
[SCEC CVM-S4 Website](http://scec.usc.edu/scecpedia/CVM-S4)

reference: Magistrale, H, Day, S, Clayton, RW, Graves, RW (2000) The SCEC southern California ref three-dimensional seismic velocity model version 2. Bulletin of the Seismological Society of America 90(6B): S65–S76

reference: Kohler, MD, Magistrale, H, Clayton, RW (2003) Mantle heterogeneities and the SCEC ref three-dimensional seismic velocity model version 3. Bulletin of the Seismological Society of America 93(2): 757–774

### Bullseyes features in CVM-S4
The bullseyes features that are due to borehole readings embedded within the rules in CVM-S4 become more noticeable due to the GTL processing in CVM-S4. This features will also show up in CVM-S4.26M01.

## CVM-S4.26
Tomography improved version of CVM-S4 with no geotechnical layer but has an optional 
Ely-Jordan GTL (abbr:cvms5) [1.2G]. 

CVM-S4.26 is full-3-D tomography (F3DT) based model developed using a combination of the scattering-integral method (SI-F3DT) and the adjoint-wavefield method (AW-F3DT) to iteratively improve a 3-D starting model, the Southern California Earthquake Center (SCEC) Community Velocity Model version 4.0 (CVM-S4). More than half-a-million misfit measurements made on about 38,000 earthquake seismograms and 12,000 ambient-noise correlagrams have been assimilated into our inversion. After 26 F3DT iterations, synthetic seismograms computed using CVM-S4.26, show substantially better fit to observed seismograms at frequencies below 0.2 Hz than those computed using our 3-D starting model. CVM-S4.26 reveals strong crustal heterogeneities throughout Southern California, some of which are completely missing in other existing southern California seismic models include CVM-S4 and CVM-H, but exist in models obtained from previous crustal-scale 2-D active-source refraction tomography models. At shallow depths, our model shows strong correlation with sedimentary basins and reveals velocity contrasts across major mapped strike-slip and dip-slip faults. At middle to lower crustal depths, structural features in this model provides new insights into regional tectonics.

The tomography was performed on a 500m x 500m x 500m resolution mesh for the full region. The results are delivered on this fairly low resolution mesh, with linear interpolation used to determine material properties between mesh points. The tomography used a minimum Vs value 
for the region at about 900m/s, so this model does not deliver any low (or realistic) Vs values, when the GTL flag is set gtl = off. When the flag is set gtl = on, UCVM will add the Ely-Jordan Vs30-based GTL into the top 500 meters which provide velocities down to half the 
Vs30 values for each point, which may be 150m/s in some areas.

<pre>
# UTM Zone
utm_zone = 11

# Model directory
model_dir = s5

# GTL on or off?
gtl = off

# Number of cells in x, y, and z.
nx = 1536
ny = 992
nz = 100

# Depth, in meters
depth = 50000
depth_interval = 500

# Density scaling parameters
p5 = -0.0024189659303912917
p4 = 0.015600987888334450
p3 = 0.051962399479341816
p2 = -0.51231936640441489
p1 = 1.2550758337054457
p0 = 1.2948318548300342

# Corners, in UTM projection.
bottom_right_corner_e   = 596013.92402056302
bottom_right_corner_n   = 3368878.9393477398     
bottom_left_corner_e    = 10616.346941343043
bottom_left_corner_n    = 3863137.9139448642
top_right_corner_e      = 915108.80599173578
top_right_corner_n              = 3746813.1405760832
top_left_corner_e               = 329711.22891251586
top_left_corner_n               = 4241072.1151732076
</pre>

reference: Lee, E.-J., P. Chen, T. H. Jordan, P. J. Maechling, M. A. M. Denolle, and G. C.Beroza (2014), Full 3-D tomography for crustal structure in Southern California based on the scattering-integral and the adjoint-wavefield methods, J. Geophys. Res. Solid Earth, 119, doi:10.1002/2014JB011346. SCEC Contribution 6093

## CVM-S4.26.M01
CVM-S4.26 with added geotechnical layer (abbr:cvmsi)[1.3G]. 

CVM-S4.26.M01 is a 3D seismic velocity model based upon CVM-S4.26 which is a tomography improved version of the CVM-S4 model. CVM-S4.26.M01 preserves some of the geotechnical information in the original CVM-S4 model that was lost during the tomography improvements used to create CVM-S4.26. The CVM-S4.26.M01 model combines material properties from the CVM-S4.26 model by Chen et al (2011) together with near surface properties from the original CVM-S4 model. The goal of the CVM-S4.26.M01 model is to generate high resolution velocity meshes (<100m mesh spacing) for use in high frequency ground motion simulations from the low resolution CVM-S4.26 perturbation model. The CVM-S4.26 tomographic process imposed a minimum Vs of 1000m/s and it was performed on a 500m grid. The CVM-S4 geotechnical information is rule based and therefore arbitrary precision. The CVM-S4.26.M01 model integrates CVM-S4.26 perturbations while still honoring the CVM-S4 geotechnical layer (GTL) information in the top 350m. The desired effect is to recover the CVM-S GTL while smoothly adding in positive and negative perturbations of the CVM-S4.26 model. The M01 refers to the method developed to merge the arbitrary near surface information in the top 350m from CVM-S4 into the lower resolution (500m) properties from CVM-S4.26. Since the perturbations were calculated using a Vs minimum of 1000m/s, in certain areas of CVM-S (like boreholes), doing a straight trilinear interpolation of the perturbations with the CVM-S material properties can result in negative Vs and/or Vp values, so specific rules were introduced to avoid these issues. The resulting model, called CVM-S4.26.M01, implements rules to smoothly merge the near surface properties from CVM-S4 in the top 350m with the tomography improved model in CVM-S4.26. Below 350m, CVM-S4.26 and CVM-S4.26.M01 are expected to return identical properties.

This is a version of the CVM-S4.26 model that combines the tomography improved CVM-S4.26 
model with some elements of the CVM-S rule-based geotechnical layer in the top 350m. This 
provides more realistic low Vs values often wanted in 3D ground motion simulations in the 
Los Angeles Region. The algorithm used to combine the tomography mesh, and the geotechnical 
layer are defined the UCVM site.

reference: Lee, E.-J., P. Chen, T. H. Jordan, P. J. Maechling, M. A. M. Denolle, and G. C.Beroza (2014), Full 3-D tomography for crustal structure in Southern California based on the scattering-integral and the adjoint-wavefield methods, J. Geophys. Res. Solid Earth, 119, doi:10.1002/2014JB011346. SCEC Contribution 6093

## CCA06
Central California Area Velocity Model at iteration 6 with an optional Ely-Jordan 
GTL (abbr: cca) [1.1G]. 

This is a trilinearly interpolated version of the 6th iteration of Po Chen and En-Jui Lee's full 3D tomographic inversions of the central 
California region. The inversions were done on a 500m coarse mesh, however the trilinearly interpolation allows this model to be queried at arbitrary precision. The GTL flag is default to off. When the flag is set gtl = on, UCVM will add the Ely-Jordan 
Vs30-based GTL into the top 500 meters.

<pre>
# UTM Zone
utm_zone = 10

# Model directory
model_dir = i06

# GTL on or off?
gtl = off

# Number of cells in x, y, and z.
nx = 1024
ny = 896
nz = 100

# Depth, in meters
depth = 50000
depth_interval = 500

# Density scaling parameters
p5 = -0.0024189659303912917
p4 = 0.015600987888334450
p3 = 0.051962399479341816
p2 = -0.51231936640441489
p1 = 1.2550758337054457
p0 = 1.2948318548300342


# Corners, in UTM projection.
top_left_corner_e       = 503240.523120
top_left_corner_n       = 4051863.829470
bottom_left_corner_e    = 779032.901477
bottom_left_corner_n    = 3699450.983449
top_right_corner_e      = 906054.312483
top_right_corner_n      = 4367099.140150
bottom_right_corner_e   = 1181846.690839
bottom_right_corner_n   = 4014686.294129

# Data Layout Parameters 
seek_axis = fast-X
seek_direction = bottom-up
</pre>

reference: Jordan, T. H., Callaghan, S. (2018) SCEC Central Coast Seismic Velocity Model,  USGS 2018 San Francisco Bay Region Seismic Velocity Models for Seismic Hazard Assessment Workshop, Oral Presentation, March 18, 2018

## ALBACORE
ALBACORE Southern California off-shore Velocity Model (abbr:albacore) [2.3Mb]. 

ALBACORE is a shear wave velocity model for offshore Southern California that images plate boundary deformation including both thickening and thinning of the crustal and mantle lithosphere at the westernmost edge of the North American continent. The Asthenospheric and Lithospheric Broadband Architecture from the California Offshore Region Experiment (ALBACORE) ocean bottom seismometer array, together with 65 stations of the onshore Southern California Seismic Network, was used to measure ambient noise correlation functions and Rayleigh wave dispersion curves which are inverted for 3-D shear wave velocities. The resulting velocity model defines the transition from continental lithosphere to oceanic, illuminating the complex history and deformation in the region.

This model was developed using off-shore ocean bottom sensors. This model is unique that it is
defined as query by depth on shore, but query by elevation off-shore. This means, if you query a 
point in the ocean, depth 0 is not 0 meters below ground level, but 0 meters below mean sea 
level. In this case, ALBACORE will return Vs=0 to indicate you are in water.

ALBACORE model is unusual in that it defines the model with elevation on land, but queries 
off-shore are relative to sea level.

reference: Bowden, D. C., Kohler, M. D., Tsai, V. C., & Weeraratne, D. S. (2016). Offshore southern California lithospheric velocity structure from noise cross-correlation functions. Journal of Geophysical Research, 121(5), 3415-3427. doi:10.1002/2016JB012919

## IVLSU
The SSIP Imperial Valley Velocity Model (abbr:ivlsu) [2.3Mb]. 

This model provides P-wave velocities for the shallow crust in the southern Salton Trough,
from the southern Salton Sea to the USA-Mexico border. The model combines travel-time 
observations from explosions recorded during the Salton Seismic Imaging Project (SSIP) and 
the IV1979 active source experiment with local earthquake recordings. The model extends from
the surface to 8-km depth.

reference: Persaud P., (2016) Integrated 3-D Seismotectonic-Velocity Model of the Salton Trough Region based on Seismicity and Explosive Shots from the Salton Seismic Imaging Project Final Technical Report to U.S. Geological Survey NEHRP, Award G15AP00062.

reference: Persaud P., Y. Ma, J. M. Stock, J. Hole, G. Fuis and L. Han (2016), Fault zone characteristics and basin complexity in the southern Salton Trough, California , Geology, 44(9), p. 747-750, doi:10.1130/G38033.1

## CVLSU
The SSIP Coachella Valley Velocity Model (abbr:cvlsu) [684K].

This model provides P-wave velocities for the shallow crust in the northern Salton Trough.
The model combines travel-time observations from explosions recorded during the 
Salton Seismic Imaging Project (SSIP) with local earthquake recordings. The model extends 
from the surface to 9-km depth.

reference: Persaud P., Y. Ma, J. M. Stock, J. Hole, G. Fuis and L. Han (2016), Fault zone characteristics and basin complexity in the southern Salton Trough, California , Geology, 44(9), p. 747-750, doi:10.1130/G38033.1

## WFCVM
Wasatch Front Community Velocity Model (abbr:wfcvm) [45M].

The Wasatch Front CVM consists of detailed, rule-based representations of the major populated sediment-filled basins, embedded in a 3D crust, over a variable depth Moho, over upper mantle velocities. The basins are parameterized as a set of objects and rules implemented in a computer code that generates seismic velocities and density at any desired point. The objects are stratigraphic surfaces constructed from geological, geophysical, and geotechnical data, and the rule is Faust’s relation Vp = k(da)1/6 where Vp is P-wave velocity, d is the maximum depth of burial of the sediments, a is the sediment age, and k is a constant. Age at any point in a basin can be interpolated from the surfaces. The constant k is calibrated for each surface by comparison to well sonic logs and seismic refraction surveys. Density is derived from Vp using a standard relation; density is used to find Poisson's ratio and Vs is calculated from the Vp and Poisson's ratio.  The shallow basin velocities are directly constrained by geotechnical borehole logs and detailed surface site response unit mapping based on surface geology and Vs30 measurements

reference: Magistrale, H, Olsen, KB, Pechmann, JC (2008) Construction and verification of a Wasatch front community velocity model. Technical report no. HQGR.060012, 14 pp. Reston, VA: US Geological Survey

## CVM-H Basin Models
The CVM-H basin models describe seismic P- and S-wave velocities, and densities in sedimentary basins, based on sonic logs in wells, stacking velocities in seismic reflection surveys, and calibrated age-depth relationships in some basins. The base of models is the top of crystalline or metamorphic rocks below the basins.

These basin models are found in the CVM-H v15.1 model. However, these basin models are delivered as standlalone models so they can be combined with background models more easily.

These basin models are not identical to the basins within CVM-H for historical reasons. As an example,
The regional CVM-H originally came with a high resolution model for the LA area, in parallel with a 
lower resolution model for the larger region, and also including the LA area. Subsequently, only the 
regional lower resolution model was updated which led to inconsistencies at the boundaries of the
higher resolution model for the LA area. The UCVM now queries the older, high resolution model in 
the LA area and the newer lower resolution outside the LA area for CVM-H.  This is the reason for the 
vertical discontinuities in the plots. The LA basin only model is extracted from the newer, lower 
resolution model and is therefore very consistent with the CVM-H outside of the basin area but is not
identical to the higher resolution model for LA area in CVM-H.

reference: Plesch, A., C.H. Thurber, C. Tape, and J.H. Shaw (2021, 08), The SCEC CVM effort: new basin models, enhanced access and tomographic updates. Oral Presentation at 2021 SCEC Annual Meeting

### CVMHLABN
CVMH Los Angeles Basin Velocity Model (abbr:cvmhlabn) [1.6G].

### CVMHSGBN 
CVMH San Gabriel Valley Basin Velocity Model (abbr:cvmhsgbn) [1.4G].

### CVMHVBN
CVMH Ventura Basin Velocity Model (abbr:cvmhvbn) [1.5G].

### CVMHIBBN
CVMH Inner Borderland Basin Velocity Model (abbr:cvmhibbn) [2.1G].

### CVMHRBN
CVMH Ridge Basin Velocity Model (abbr:cvmhrbn) [1.4G].

### CVMHSBBN
CVMH San Bernardino Basin Velocity Model (abbr:cvmhsbbn) [1.3G].

### CVMHSBCBN
CVMH Santa Barbara Channel Basin Velocity Model (abbr:cvmhsbcvm) [1.6G].

### CVMHSMBN
CVMH Santa Maria Basin Velocity Model (abbr:cvmhsmbn) [1.6G].

### CVMHSTBN
CVMH Salton Trough Basin Velocity Model (abbr:cvmhstbn) [2.5G] .

## CANVAS
The California-Nevada Adjoint Simulations (CANVAS) model is a radially anisotropic adjoint waveform 
tomography model of the crust and uppermost mantle of California and Nevada (abbr:canvas) [39M].

This model describes radially anisotropic P- and S-wave speeds for California and Nevada based on 
publicly available broadband data. CANVAS was determined by optimizing the fit between observed and 
synthetic data for moderate-magnitude (Mw 4.5-6.5) earthquakes that occurred within its domain. 
CANVAS effectively predicts waveform fits down to minimum periods of 12 seconds.

Queries off-shore are relative to sea level. (depth=0 at sea-level over water bodies)

reference: Doody, C., Rodgers, A., Afanasiev, M., Boehm, C., Krischer, L., Chiang, A., & Simmons, N. (2023). CANVAS: An adjoint waveform tomography model of California and Nevada. Journal of Geophysical Research: Solid Earth, 128(12). https://doi.org/10.1029/2023JB027583

reference: Doody, C. (2023). Dataset for `CANVAS: An adjoint waveform tomography model of California and Nevada` [Data set]. In Journal of Geophysical Research: Solid Earth (Vol. 128, Number 12). Zenodo. https://doi.org/10.5281/zenodo.8415562

## SFCVM
USGS San Francisco Bay region 3D seismic velocity model v21.1 (abbr:sfcvm) [3G].

The USGS San Francisco Bay Region three-dimensional (3D) seismic velocity model includes a detailed domain covering the greater San Francisco Bay urban region and a regional domain at a coarser resolution covering a larger region. Version 21.1 updates only the detailed domain with adjustments to the elastic properties east and north of the San Francisco Bay. There are no changes to the underlying 3D geologic model or the regional domain seismic velocity model. Version 21.1 of the detailed domain fits seamlessly inside version 21.0 of the regional domain without any jumps in elastic properties across the boundary between the two domains. The model was constructed by assigning elastic properties (density, Vp, Vs, Qp, and Qs) to grids of points based on the geologic unit and depth from the ground surface.

reference: Aagaard, B.T., and Hirakawa, E.T., 2021, San Francisco Bay region 3D seismic velocity model v21.1: U.S. Geological Survey data release, https://doi.org/10.5066/P9TRDCHE

## SJFZ
San Jacinto Fault Zone (abbr:sjfz) [3.6M].

This San Jacinto Fault Zone velocity model was obtained using seismic tomography methods based on P and S arrival times to develop Vp, Vs and Vp/Vs models. This model was developed using a Vp/Vs inversion method based on double-difference (DD) tomography, which was adopted for the body wave part of our joint inversion to simultaneously invert 3-D wave speed models and seismic event locations using both absolute and differential arrival times. These methods were applied to a southern California plate boundary region using a data set that includes 247 472 P- and 105 448 S-wave phase picks recorded at 139 stations from 5493 events augmented by 151 575 differential travel times for better constraining the structure in the source regions. This model also incorporated 30 377 Rayleigh wave group travel times with periods ranging from 3 to 12 s.


reference:Fang, H., H. Zhang, H. Yao, A. Allam, D. Zigone, Y. Ben-Zion, C. Thurber, and R. D. van der Hilst (2016), A new algorithm for three-dimensional joint inversion of body-wave and surface-wave data and its application to the Southern California Plate Boundary Region, J. Geophys. Res. Solid Earth, 121, doi:10.1002/2015JB012702

## UWPKFCVM
The UW Parkfield Velocity Model (abbr:uwpkfcvm) [5.3M].

The UW Parkfield velocity model describes 3D seismic P- and S-wave velocities from a tomographic inversion for crustal structure in the greater Parkfield region. The inversion used the code tomoDD by Zhang and Thurber 
(BSSA, 2003), which inverts body-wave arrival times for 3D P- and S-wave velocity structure simultaneously 
with determining earthquake locations. A novel aspect of this model is that it used P- and S-wave arrivals 
from low-frequency earthquakes (LFEs) to improve resolution at greater depths than previous 
body-wave tomography studies of the Parkfield region. The coordinate system origin is 
(35° 57.60' N, -120° 30.28' W) with the Y-axis rotation to an azimuth of 139.2°.

reference:Zeng, Xiangfang, C. H. Thurber, D. R. Shelly, R. M. Harrington, E. S. Cochran, N. L. Bennington, 
D. Peterson, B. Guo and K. McClement, '3-D P- and S-wave velocity structure and low-frequency 
earthquake locations in the Parkfield, California region'.  Geophys. J. Int. (2016) 206, 1574–1585.
doi: 10.1093/gji/ggw217


## UWLINCA
The UW Statewide Velocity Model (abbr:uwlinca) [700k].

This model a three-dimensional (3D) tomographic model of the P wave velocity (Vp) structure of all of California. It was obtained using a regional-scale double-difference tomography algorithm that incorporates a finite-difference travel time calculator and spatial smoothing constraints. Arrival times from earthquakes and travel times from controlled-source explosions, recorded at network 
and/or temporary stations, were inverted for Vp on a 3D grid with horizontal node spacing of 10 to
20 km and vertical node spacing of 3 to 8 km. That model has been interpolated onto a uniform mesh. 
The original model started at 1 km above sea level, but resolution was poor, so for computaitonal 
convenience, the model presented here starts at sea level (Z = 0 km). Poorly resolved model nodes 
are masked with NaNs.

reference: Lin, G., C. H. Thurber, H. Zhang, E. Hauksson, P. Shearer, F. Waldhauser, T. M. Brocher, and J. Hardebeck (2010), A California statewide three-dimensional seismic velocity model from both absolute and differential times. Bulletin of the Seismological Society of America, 100, 225-240. doi:10.1785/0120090028. SCEC Contribution 1360

## UWSFBCVM
The UW San Francisco Bay Velocity Model (abbr:uwsfbcvm) [864k].

This model describes 3D seismic P- and S-wave velocities from a tomographic inversion for crustal  structure in the San Francisco Bay region. The inversion used a modified version of the code by  Fang et al. (JGR, 2016), which inverts both body-wave arrival times and surface-wave dispersion  measurements for 3D P- and S-wave velocity structure simultaneously with determining earthquake locations.

reference: Fang, H., H. Zhang, H. Yao, A. Allam, D. Zigone, Y. Ben-Zion, C. Thurber, and R. D. van der Hilst (2016), A new algorithm for three-dimensional joint inversion of body-wave and surface-wave data and its application to the Southern California Plate Boundary Region, J. Geophys. Res. Solid Earth, 121, doi:10.1002/2015JB012702

reference: Guo, H., T. Taira, A. Nayak, C. H. Thurber, and E. Hirakawa, Three-dimensional seismic velocity models for the San Francisco Bay region, California from joint body-wave and surface-wave tomography validated by waveform simulation, J. Geophys. Res. Solid Earth, submitted

## SJQBN        
San Joaquin Basin Velocity Model (abbr:sjqbn) [4.4M].    

San Joaquin basin Velocity Model is from Harvard Structural Geology Group...

Current sjqbn dataset in UCVM is in netcdf format extracted from CS173H dataset by Te-Yang Yeh. The data has z=0 at surface with squashed topography. (similar to cs173) 

reference: ??? 

## MUSCALNC
Multi-Scale Statewide California Velocity Model (abbr:muscalnc) [1.4G]

The Multi-Scale CALifornia (MUSCAL) statewide Vp and Vs velocity models provide high-quality integrated description of seismic
structures across the state. Starting with the CANVAS base model (Doody et al., 2023), MUSCAL incorporates multiple regional 
and local velocity datasets into a unified structure, capturing features ranging from broad crustal-mantle structures to 
fine-scale local anomalies such as sedimentary basins.
   To ensure quality, the merged multi-scale models underwent a data-informed refinement process guided by simulations of 
small validation events. A key feature of MUSCAL is the inclusion of a locally optimized near-surface low-velocity taper 
(LVT), specifically designed to better represent under-resolved shallow structures and improve the accuracy of ground-motion 
predictions.

Optional 1d background based on model's boundary/surface data points. 

Model validation simulations were ran with topography but model in UCVM is a squashed model where depth=0 for solid surface, ie. land for dry area and ocean bottom in water-covered area. In contrast to CANVAS where ocean-covered area, depth=0 is at sea level, pre-adjustment were made during incorporation with CANVAS. Exception is there are misssing data at deeper water off the coast and the appearance of water body is actually due to the missing data.

reference: Yeh, T.-Y., Y. Ben-Zion, and K.B. Olsen (2026), Multi-Scale P and S Seismic Velocity Models of California and Western Nevada, JGR, in review.<br>doi: 10.5281/zenodo.19243476

## ShakeOut2
ShakeOut Scenario 2.0 Velocity Model (abbr:shakeout2) [834M]

The velocity model for ShakeOut Scenario 2.O. Based on cvmsi(embeeded basins with elygtl) and elygtl:taper from 0 to 700m depth and vs/vp/density flloring of 200m, 500m, and 200m. Created with ucvm2mesh and converted into NetCDF data format similar to the muscalnc.

reference: ???

## Modified Hadley Kanamori 1D
Southern California regional 1D model based on Hadley-Kanamori model (abbr:1d) [8Kb].

This is the UCVM default background model. It is a modified Hadley-Kanamori 1d model
develop for southern California. This model uses linear interpolation between layers.
<pre>
    # 1D Velocity Model configuration
    #
    # Vp is interpolated between layer n to n+1.
    # Rho is derived from vp (./src/ucvm/ucvm_model_1d.c)
    # Vs is derived from Vp and Rho (./src/ucvm/ucvm_model_1d.c)
    #
    version=Hadley-Kanamori 1D (CVM-S)
    # Depth of model in layers
    num_z=9
    # Depth to start of layer (km)
    depth_vals=1.0, 5.0, 6.0, 10.0, 15.5, 16.5, 22.0, 31.0, 33.0
    # Vp at start of layer (km/s)
   vp_vals=5.0, 5.5, 6.3, 6.3, 6.4, 6.7, 6.75, 6.8, 7.8
</pre>

This model definition only gives Vp values. Vs and rho are scaled from this Vp. The 
rules UCVM uses to produce the Vs, and rho values are giving in the ../src/ucvm/ucvm_model_1d.c 
files mentioned in this configuration file.

An table from the original Hadley Kanamori paper, giving the original HK 1D model 
definition is posted on a SCEC website:
[Hadley Kanamori 1D model description](http://scec.usc.edu/scecpedia/Hadley-Kanamori)

## Northridge Region 1D
Los Angeles Region 1D model used in SCEC Broadband Platform (abbr:bbp1d) [1Kb]. 

The BBP1D model was originally constructed by R. Graves as a 1d model for the 
Northridge Region. It was developed by averaging velocity profiles from a series of 
site around the Los Angeles basin. The resulting model is used in the SCEC Broadband 
Platform when simulating regional Los Angeles area earthquakes. This model configuration
file provides a user specified flag specifying whether linear interpolation is used for 
material properties between layers. By default, linear interpolation is used.

<pre>
# Northridge Region 1D Velocity Model Configuration
#
# This 1D model was defined by Graves and Pitrarka 
# in Table 3 of their paper: doi: 10.1785/0120100057
# It is used in the SCEC Broadband Platform format
# for Los Angeles area simulations.
#

# Name of model.
version=Northridge Region 1D Velocity Profile

# Number of layers.
num_z=18

# Interpolation method. 
# Set interpolation=linear to turn on interpolation
# Set interpolation=none to turn off interpolation
interpolation=linear

# Columns
# Thickness (km) Vp (km/s) Vs(km/s) Density (gm/cm3) Qp  Qs
# Start of model.
#
--MODEL--

0.0020          1.7000  0.4500  2.0000  45.0000         22.5000
0.0040          1.8000  0.6500  2.1000  65.0000         32.5000
0.0060          1.8000  0.8500  2.1000  85.0000         42.5000
0.0080          1.9000  0.9500  2.1000  95.0000         47.5000
0.0100          2.0000  1.1500  2.2000  115.0000        57.5000
0.0700          2.4000  1.2000  2.2000  120.0000        60.0000
0.2000          2.8000  1.4000  2.3000  140.0000        70.0000
0.2000          3.1000  1.6000  2.4000  160.0000        80.0000
0.2000          3.4000  1.8000  2.4500  180.0000        90.0000
0.3000          3.7000  2.1000  2.5000  210.0000        105.0000
2.0000          4.4000  2.4000  2.6000  240.0000        120.0000
2.0000          5.1000  2.8000  2.7000  280.0000        140.0000
1.0000          5.6000  3.1500  2.7500  315.0000        157.5000
5.0000          6.1500  3.6000  2.8250  360.0000        180.0000
5.0000          6.3200  3.6500  2.8500  365.0000        182.5000
5.0000          6.5500  3.7000  2.9000  370.0000        185.0000
10.0000         6.8000  3.8000  2.9500  380.0000        190.0000
999.0000        7.8000  4.5000  3.2000  450.0000        225.0000
</pre>

The following SCEC website provides more information about this model.
https://scec.usc.edu/scecpedia/BBP_1D_LA_Basin_Model
[BBP1D LA Basin 1D Model](https://scec.usc.edu/scecpedia/BBP_1D_LA_Basin_Model)

## Sierra Foothills 1D Model
SFCVM Sierra Foothills 1D Model used in Cybershake 24.8 (abbr:sf1d) [].

This model was created by creating a 1D representation of the (unmodified) Sierra region in SFCVM v22.1.  It is intended for use in the northeastern parts of California, a region covered by few CVMs.  It was created by extracting a 1D profile from the Sierra region and then manually creating a 1D model which closely approximates this profile.  Note that the Sierra region as specified in SFCVM v22.1 has high near surface velocities (around 3500 m/s), so this is reflected in Sierra Foothills 1D as well.

| Layer Thickness (km) | Vp (km/s) | Vs (km/s) | Density (g/cm³) | Qp       | Qs       |
|----------------------|-----------|-----------|------------------|----------|----------|
| 8.8990               | 5.9000    | 3.5025    | 2.8797           | 350.2500 | 175.1250 |
| 0.0010               | 5.9000    | 3.5025    | 2.8797           | 350.2500 | 175.1250 |
| 5.4200               | 6.2024    | 3.6414    | 2.9335           | 364.1400 | 182.0700 |
| 9.5200               | 6.7352    | 3.8763    | 3.0381           | 387.6300 | 193.8150 |
| 6.1600               | 7.0800    | 4.0367    | 3.1116           | 403.6700 | 201.8350 |
| 9.6000               | 7.6173    | 4.3354    | 3.2327           | 433.5400 | 216.7700 |
| 0.2700               | 7.7511    | 4.4031    | 3.2840           | 440.3100 | 220.1550 |
| 0.2650               | 7.7791    | 4.4227    | 3.3000           | 442.2700 | 221.1350 |
| 4.8650               | 7.7796    | 4.4256    | 3.3000           | 442.5600 | 221.2800 |
| 0.0010               | 7.8257    | 4.4593    | 3.2153           | 445.9300 | 222.9650 |
| 0.9990               | 7.8255    | 4.4587    | 3.2150           | 445.8700 | 222.9350 |
| 3.0000               | 7.8326    | 4.4644    | 3.2180           | 446.4400 | 223.2200 |
| 999.0000             | 7.9200    | 4.5740    | 3.1160           | 457.4000 | 228.7000 |


## State-wide Topography and Vs30 Model
To provide query by depth and query by elevation and Vs30 values for all models,
UCVM provides a statewide topography and Vs30 model. This is constructed as an
etree data structure that stores the topography and vs30 values. The topography
data is provided by USGS DEM. The Vs30 data is provided by Thompson California 
Vs30 Model(2018/2022). For regions outside of California, the Vs30 values were derived 
from the Wald vs30 topography relationship. The regional specification for the UCVM 
topography and Vs30 etree are:
<pre>
# UCVM model config file
# Projection parameters for reference
proj_str=+proj=aeqd +lat_0=36.0 +lon_0=-120.0 +x_0=0.0 +y_0=0.0
proj_origin=-129.75,40.75
proj_rot=55.0
proj_size=1800000.0,900000.0
</pre>

## CS248
CS248 is the velocity model used for CyberShake Study 24.8 in Northern California (abbr:cs248) [394G].

This model was suppressed from this release, due to it's large size and  limited use, but can be accessed per request. This model was constructed by tiling together the USGS SFCVM v21.1, CCA-06, and a 1D velocity model derived from the Sierra region of the SFCVM(SF1d). The Nakata/Pitarka correction was applied to the gabbro.  The minimum Vs was 400 m/s, interfaces were smoothed at a distance of 20km, an Ely-Jordan taper was applied to the top 700m, the Vp/Vs ratio was capped at 4, and the surface point was populated at a depth of 20m.

Plots and diagrams of the model available at [CyberShake Northen California w/SFCVM, CCA and sf1d velocity models](https://strike.scec.org/scecpedia/CyberShake_Study_24.8#Velocity_Model)]

## CS17.3
CyberShake Study 17.3 Central California Velocity Model with an optional Ely-Jordan GTL 
(abbr:cs173) [72Gb]. 

This model was suppressed from this release, due to it's large size and  limited use, but can be accessed per request. CyperShake Study 17.3 
Central California Velocity Model. This is a 175m resolution mesh tiled from CCA06, CenCal, CVM-S4.26-M01 with 10km smoothing on each horizontal interface used in the CyberShake Study 17.3, a Central California Seismic Hazard Model. The GTL flag is default to off. When the flag is set, gtl = on, UCVM will add the Ely-Jordan Vs30-based GTL into the top 175 meters.

<pre>
# UTM Zone
utm_zone = 11

# Model directory
model_dir = cs173

# GTL on or off?
gtl = off

# Number of cells in x, y, and z.
nx = 3200 
ny = 6960 
nz = 288 

# Depth, in meters
depth = 50400
depth_interval = 175

bottom_left_corner_e = 548969.079292
bottom_left_corner_n = 3459243.769232
top_left_corner_e    = -448610.671359
top_left_corner_n    = 4157755.975881
bottom_right_corner_e = 870071.761707
bottom_right_corner_n = 3917825.705794
top_right_corner_e   = -127508.133290
top_right_corner_n   = 4616338.305196

# Seek method, fast-X or fast-Y
seek_axis = fast-Y
seek_direction = top-down
</pre>

Plots and diagrams of the model available at: [CyberShake Central California - 2017](https://strike.scec.org/scecpedia/CyberShake_Study_17.3#Velocity_Models)]

## CS17.3-H
CyberShake Study 17.3 Central California Velocity Model integrated with Harvard Structural Geology Group's 
Santa Maria and San Joaquin Basin Models with an optional Ely-Jordan GTL (abbr:cs173h) [72Gb].

This model was suppressed from this release, due to it's large size and limited use, but is 
available per request. CyperShake Study 17.3 Central California 
Velocity Model integrated with Harvard Structural Geology Group's Santa Maria and San Joaquin Basin Models. 
The GTL flag is default to off.  When the flag is set, gtl = on, UCVM will add the 
Ely-Jordan Vs30-based GTL into the top 175 meters.

Plots and diagrams of the model avaialble at: [CyberShake Central Califorina w/ Harvard San Joaquin and Santa Maria Basins](https://strike.scec.org/scecpedia/UCVMC_CS17.3-H_plots)]

<pre>
# UTM Zone
utm_zone = 11

# Model directory
model_dir = cs173h

# GTL on or off?
gtl = off

# Number of cells in x, y, and z.
nx = 3200 
ny = 6960 
nz = 288 

# Depth, in meters
depth = 50400
depth_interval = 175

bottom_left_corner_e = 548969.079292
bottom_left_corner_n = 3459243.769232
top_left_corner_e    = -448610.671359
top_left_corner_n    = 4157755.975881
bottom_right_corner_e = 870071.761707
bottom_right_corner_n = 3917825.705794
top_right_corner_e   = -127508.133290
top_right_corner_n   = 4616338.305196

# Seek method, fast-X or fast-Y
seek_axis = fast-Y
seek_direction = top-down
</pre>


## USGS Bay Area Model (Deprecated in version 25.7)
USGS developed San Francisco and Central California velocity model (abbr:cencal) [15G].

Cencal v08.3.0. Cencal is The USGS 3-D Geologic and Seismic Velocity Models of the 
San Francisco Bay region. This model provide a three-dimensional view of the geologic 
structure and physical properties of the region down to a depth of 45 km (28 miles). 
Construction of this 3D Bay Area model was a joint effort of the USGS Earthquake Hazards 
Program and the USGS National Cooperative Geologic Mapping Program.

Computational research has shown that the 3-D structure of the earth has a significant 
impact on how strongly an earthquake is felt at different locations and on the duration of
the shaking. Because seismic waves propagate through different rock types with differing 
speeds that depend on the rock properties, the waves can be reflected and refracted as they
travel through various rock types. These effects need to be understood in order to predict
the shaking in future large earthquakes.

The Cencal 3-D models combine 100 years of surface geologic mapping by the USGS, the 
California Geological Survey, and many other institutions together with decades of research
into the seismic properties of the rocks in the Bay Area. Traditional two-dimensional 
geologic maps show only the distribution of rock units at Earth's surface.

The Cencal Seismic Velocity Model is defined in two files, formatted as etrees.

* Detailed model USGSBayAreaVM-08.3.0.etree.gz (1.6 GB)
This is an Etree database file for inner, fine resolution model covering the San Francisco Bay area

* Regional model USGSBayAreaVMExt-08.3.0.etree.gz(1.1 GB)
This is an Etree database file for outer, coarser resolution model. The model fits around
the detailed model and extends the region covered by the model. If you are only interested 
in the volume covered by the detailed model, you do not need to download this model.

* Cencal Coverage Region

<pre>
        Detailed        Regional (Extended)
Approx. Dimensions      290km   140km   650km   330km
SE corner (lon,lat)     -120.644051     37.050062       -118.944514     36.702176
SW corner (lon,lat)     -121.922036     36.320331       -121.930857     35.009018
NW corner (lon,lat)     -123.858493     38.424179       -126.353173     39.680558
NE corner (lon,lat)     -122.562365     39.174505       -123.273199     41.484869
</pre>

* Topography Support

* Native Model Resolution
<pre>
  Detailed model
  Elevation1    Horiz. Resolution       Vertical Resolution
  z > -400m     100m    25m
  -400m > z > -3200m    200m    50m
  -3200m > z > -6400m   400m    100m
  -6400m > z > -45000m  800m    200m
</pre>

  Transition from detailed model to extended model. This is a region 3.2km in width 
surrounding the detailed model. It is part of the extended model.
<pre>
  Elevation     Horiz. Resolution       Vertical Resolution (see elevation note)
  z > -3200m    200m    50m
  -3200m > z > -6400m   400m    100m
  -6400m > z > -45000m  800m    200m

  Extended model
  Elevation     Horiz. Resolution       Vertical Resolution (see elevation model)
  z > -6400m    400m    100m
  -6400m > z > -45000m  800m    200m

  Elevation is given with respect to mean sea level, so -400m corresponds to 400m below mean sea level.
</pre>

* Native Projection:
The detailed and regional velocity models are rectangular volumes in a Transverse Mercator (TM) projection with the following parameters:

<pre>
Scale factor for central meridian: 0.99960000
Longitude of central meridian: -123.00000
Latitude of origin: 35.00000
False easting: 0.00000
False northing: 0.00000
Azimuths of sides: 53.638, 323.638
</pre>

* Model External Website
https://earthquake.usgs.gov/data/3dgeologic/

## Map Regions

This Map shows coverage region for California CVMs registered into UCVM.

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
A KML file that can display the UCVM model regions is avialable here:
* [UCVM v25.7.0 Coverage Regions KML File](https://g-c662a6.a78b8.36fe.data.globus.org/ucvm/v25_7/UCVM_Coverage_Regions_v25_7.kml)
