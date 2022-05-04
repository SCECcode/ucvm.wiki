### Geotechnical Layers
The geotechnical characteristics of soils are an important aspect of the construction of buildings and structures such as tunnels, bridges, etc. These low velocity upper surface regions have significant effect on ground motion simulations, particularly at higher frequencies, above 0.5Hz and higher. For that reason, ground motion simulation modelers often want material properties from CVMs to contain accurate Vs values in the top 300-500 meters.

### Ely-Jordan GTL method
UCVM provides a method for integrating low surface Vs values into the top 0-350m (user defined) of existing velocity models. This is useful because in some cases, existing velocity models do not provide detailed near surface velocity values. The UCVM supported optional GTL is based on the Ely-Jordan method that uses the surface site characteristics as an observation that can be used to provide an estimated near surface Vs value. The method then smoothly merges this surface-based Vs estimate into the underlying model Vs using a interpolation scheme developed by Ely.

### Using the ucvm_query GTL option
The basic ucvm_query method provides a command line (and API) option to add GTL values to returned material properties. The effect of this option is to modify the native velocity model material properties in the top 350m (user defined) using information about the near surface geology. The end effect is to return lower Vs values in many areas which better reflect actual Vs values in many areas of California. 

ucvm_query returns both the original model Vs values, and the modified Vs values when this option is used. The modified values are returned in the "combined" data columns of the ucvm_query return string.

In this example, the native material properties are returned in columns 6,7,8 and the modified (or combined) values are returned in columns 14,15,16. In nearly all cases, the GTL modifications are made for material properties in top 300-500m, and do not effect properties below that.

ucvm_query return values are:
<pre>
Col 0: lon - Input lon in decimal degrees
Col 1: lat - Input latitude in decimal degree
Col 2: Z  - Input depth (or elevation) in meters
Col 3: elevation - Returned elevation (m) from UCVMC Digital Elevation Map
Col 4: vs30_from_Map - Returned Vs30 (m/s) from a Wills-Wald site type to Vs30 relationship (for points in California), or from Wald topography relation (outside of California)
Col 5: cvm_name - Input name of user specified CVM that was queried
Col 6: cvm_vp(m/s) - Returned Vp (m/s) from specified CVM
Col 7: cvm_vs(m/s) - Returned Vs (m/s) from specified CVM
Col 8: cvm_rho(kg/m3) - Returned density (kg/m3) from specified CVM
Col 9: gtl_name - Geotechnical used to modify values in top 350m
Col 10: gtl_vp - Geotechnical layer Vp
Col 11: gtl_vs - Geotechnical Layer Vs
Col 12: gtl_rho - Geotechincal layer rho
Col 13: combining_algorithm_name - Name of algorigthm used to combine base model and GTL
Col 14: combined_vp - Returned Vp based on base model and GTL
Col 15: combined_vs - Returned Vs based on base model and GTL
Col 16: combined_rho - Returned rho based on base model and GTL
</pre>

<pre>
 -118.0000    34.0000      0.000    280.896    390.000         1d   5000.000   2886.751   2654.500     elygtl      0.000    390.000      0.000        ely    824.177    195.000   1084.062
</pre>




<pre>
./ucvm_query -f ../conf/ucvm.conf -m 1d,elygtl:ely -z 0,350
Using Geo Depth coordinates as default mode.
-118 34 0
-118 34 100
-118 34 200
-118 34 300
-118 34 400
-118 34 500
 -118.0000    34.0000      0.000    280.896    390.000         1d   5000.000   2886.751   2654.500     elygtl      0.000    390.000      0.000        ely    824.177    195.000   1084.062
 -118.0000    34.0000    100.000    280.896    390.000         1d   5000.000   2886.751   2654.500     elygtl      0.000    390.000      0.000        ely   3423.315   1528.545   2305.443
 -118.0000    34.0000    200.000    280.896    390.000         1d   5000.000   2886.751   2654.500     elygtl      0.000    390.000      0.000        ely   4333.536   2277.050   2439.286
 -118.0000    34.0000    300.000    280.896    390.000         1d   5000.000   2886.751   2654.500     elygtl      0.000    390.000      0.000        ely   4848.471   2746.588   2511.898
 -118.0000    34.0000    400.000    280.896    390.000         1d   5000.000   2886.751   2654.500       none      0.000      0.000      0.000      crust   5000.000   2886.751   2654.500
 -118.0000    34.0000    500.000    280.896    390.000         1d   5000.000   2886.751   2654.500       none      0.000      0.000      0.000      crust   5000.000   2886.751   2654.500
</pre>

The GTL is calculated small surface velocities and gradually increasing them by depth using the “ely” interpolation function and after 350m the interpolation and GTL are no longer used.

In UCVM, geotechnical layer (GTL) refers to the near-surface region of the velocity models.  These regions have significant impact on ground motion simulations.

* CVMs with GTLs : CVM-H, CVM-S4, CVM-S4.26, CVM-4.26.M01, CCA06, CS17.3, CS17.3-H

* Description of Ely-Jordan GTL method
* [Ely Jordan Geotechnical layer](https://github.com/SCECcode/UCVMC/wiki/Geotechnical-Layer-(GTL))
* [Technical Description of Ely-Jordan method](https://www.elygeo.net/vs30gtl-ely+4-2016/)


## How to enable/disable GTL from models
Both CVM-S4 and CVM-S4.26.M01 have builtin GTL that can not be disabled. For other models with GTL, there are two different methods for enable and disable GTL depending on the models.

### CVM-H 
The default GTL setting for CVM-H is off and the flag can be found in installdir/conf/ucvm.conf file.

<pre>
# CVM-H model flags. The model defaults are:
# No 1D background model
# No GTL added
#
cvmh_param=USE_1D_BKG,False
cvmh_param=USE_GTL,False
#
</pre>

To enable GTL, update the last line to be,
<pre>
cvmh_param=USE_GTL,True
</pre>

### CVM-S4.26, CCA06, CS17.3, CS17.3-H
The default GTL setting for CVM-S4.26, CCA06, CS17.3 and CS17.3-H are off. The GTL setting can be set in each model's config file located at installdir/model/cvms5/data/config, installdir/model/cca/data/config, installdir/model/cs173/data/config and installdir/model/cs173h/data/config

<pre>
# GTL on or off?
gtl = off 
</pre>

To enable GTL, change the line to
<pre>
gtl = on
</pre>

UCVM can add the Ely Jordan GTL to velocity models using a command line parameters. The following three queries are for the same cvm-h points, without GTL, with elygtl:ely and elygtl:linear.

When addin the elygtl, a -z parameter is required to indicate the start and end values.

