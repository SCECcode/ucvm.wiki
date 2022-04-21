In UCVM, geotechnical layer (GTL) refers to the near-surface region of the velocity models.  These regions have significant impact on ground motion simulations.

* CVMs with GTLs : CVM-H, CVM-S4, CVM-S4.26, CVM-4.26.M01, CCA06, CS17.3, CS17.3-H

* Description of Ely-Jordan GTL method
* [Ely Jordan Geotechnical layer](https://github.com/SCECcode/UCVMC/wiki/Geotechnical-Layer-(GTL))
* [Technical Description of Ely-Jordan method](https://elygeo.net/2016-Vs30GTL-Ely+4.html)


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

## CVM-H, UCVM.conf CVM-H GTL,false
<pre>

[ucvm@ac3e0e643150 target]$ ucvm_query -f /app/ucvm/conf/ucvm.conf -m cvmh < querypts.txt
Using Geo Depth coordinates as default mode.
 -118.4810    34.3120    100.000    386.051    397.973       cvmh   1946.508    505.610   1880.905       none      0.000      0.000      0.000      crust   1946.508    505.610   1880.905
 -118.5000    34.5000    100.000    573.044    527.718       cvmh   3994.835   2271.410   2392.620       none      0.000      0.000      0.000      crust   3994.835   2271.410   2392.620
 -117.5000    33.5500    100.000    381.905    518.900       cvmh   5087.308   2795.410   2548.363       none      0.000      0.000      0.000      crust   5087.308   2795.410   2548.363
 -117.5000    35.5000    100.000    721.905    394.017       cvmh   4855.963   2866.868   2513.006       none      0.000      0.000      0.000      crust   4855.963   2866.868   2513.006
 -116.5000    34.4000    100.000    791.036    293.500       cvmh   4730.289   2751.258   2494.663       none      0.000      0.000      0.000      crust   4730.289   2751.258   2494.663
</pre>

## CVM-H UCVM.conf CVM-H GTL,false, elygtl:ely -z 0,350
<pre>
[ucvm@ac3e0e643150 target]$ ucvm_query -f /app/ucvm/conf/ucvm.conf -m cvmh,elygtl:ely -z 0,350 < querypts.txt
Using Geo Depth coordinates as default mode.
 -118.4810    34.3120    100.000    386.051    397.973       cvmh   2139.914    672.340   1965.082     elygtl      0.000    397.973      0.000        ely   2226.984    600.934   1999.243
 -118.5000    34.5000    100.000    573.044    527.718       cvmh   4398.315   2524.129   2448.169     elygtl      0.000    527.718      0.000        ely   3334.547   1485.425   2289.937
 -117.5000    33.5500    100.000    381.905    518.900       cvmh   5074.826   2788.256   2546.395     elygtl      0.000    518.900      0.000        ely   3609.738   1589.793   2335.911
 -117.5000    35.5000    100.000    721.905    394.017       cvmh   4860.199   2866.500   2513.634     elygtl      0.000    394.017      0.000        ely   3369.378   1523.207   2296.108
 -116.5000    34.4000    100.000    791.036    293.500       cvmh   4713.636   2738.400   2492.270     elygtl      0.000    293.500      0.000        ely   3177.536   1389.021   2260.583
</pre>

## CVM-H UCVM.conf CVM-H GTL,false, elygtl:linear -z 0,350
<pre>
[ucvm@ac3e0e643150 target]$ ucvm_query -f /app/ucvm/conf/ucvm.conf -m cvmh,elygtl:linear -z 0,350 < querypts.txt
Using Geo Depth coordinates as default mode.
 -118.4810    34.3120    100.000    386.051    397.973       cvmh   2139.914    672.340   1965.082     elygtl      0.000    397.973      0.000     linear      0.000      0.000      0.000
 -118.5000    34.5000    100.000    573.044    527.718       cvmh   4398.315   2524.129   2448.169     elygtl      0.000    527.718      0.000     linear      0.000      0.000      0.000
 -117.5000    33.5500    100.000    381.905    518.900       cvmh   5074.826   2788.256   2546.395     elygtl      0.000    518.900      0.000     linear      0.000      0.000      0.000
 -117.5000    35.5000    100.000    721.905    394.017       cvmh   4860.199   2866.500   2513.634     elygtl      0.000    394.017      0.000     linear      0.000      0.000      0.000
 -116.5000    34.4000    100.000    791.036    293.500       cvmh   4713.636   2738.400   2492.270     elygtl      0.000    293.500      0.000     linear      0.000      0.000      0.000
</pre>

## CVM-H, UCVM.conf CVM-H GTL,true
<pre>
[ucvm@ac3e0e643150 target]$ ucvm_query -f /app/ucvm/conf/ucvm.conf -m cvmh < querypts.txt
Using Geo Depth coordinates as default mode.
 -118.4810    34.3120    100.000    386.051    397.973       cvmh   2164.931    561.880   1975.122       none      0.000      0.000      0.000      crust   2164.931    561.880   1975.122
 -118.5000    34.5000    100.000    573.044    527.718       cvmh   3571.999   1661.088   2329.946       none      0.000      0.000      0.000      crust   3571.999   1661.088   2329.946
 -117.5000    33.5500    100.000    381.905    518.900       cvmh   3633.909   1606.619   2339.684       none      0.000      0.000      0.000      crust   3633.909   1606.619   2339.684
 -117.5000    35.5000    100.000    721.905    394.017       cvmh   3221.180   1432.285   2269.012       none      0.000      0.000      0.000      crust   3221.180   1432.285   2269.012
 -116.5000    34.4000    100.000    791.036    293.500       cvmh   3256.877   1437.267   2275.747       none      0.000      0.000      0.000      crust   3256.877   1437.267   2275.747
</pre>

## CVM-H UCVM.conf CVM-H GTL,true elygtl:ely -z 0,350
<pre>
[ucvm@ac3e0e643150 target]$ ucvm_query -f /app/ucvm/conf/ucvm.conf -m cvmh,elygtl:ely -z 0,350 < querypts.txt
Using Geo Depth coordinates as default mode.
 -118.4810    34.3120    100.000    386.051    397.973       cvmh   2139.914    672.340   1965.082     elygtl      0.000    397.973      0.000        ely   2226.984    600.934   1999.243
 -118.5000    34.5000    100.000    573.044    527.718       cvmh   4398.315   2524.129   2448.169     elygtl      0.000    527.718      0.000        ely   3334.547   1485.425   2289.937
 -117.5000    33.5500    100.000    381.905    518.900       cvmh   5074.826   2788.256   2546.395     elygtl      0.000    518.900      0.000        ely   3609.738   1589.793   2335.911
 -117.5000    35.5000    100.000    721.905    394.017       cvmh   4860.199   2866.500   2513.634     elygtl      0.000    394.017      0.000        ely   3369.378   1523.207   2296.108
 -116.5000    34.4000    100.000    791.036    293.500       cvmh   4713.636   2738.400   2492.270     elygtl      0.000    293.500      0.000        ely   3177.536   1389.021   2260.583
</pre>

## CVM-H UCVM.conf CVM-H GTL,true elygtl:linear -z 0,350
<pre>
[ucvm@ac3e0e643150 target]$ ucvm_query -f /app/ucvm/conf/ucvm.conf -m cvmh,elygtl:linear -z 0,350 < querypts.txt
Using Geo Depth coordinates as default mode.
 -118.4810    34.3120    100.000    386.051    397.973       cvmh   2139.914    672.340   1965.082     elygtl      0.000    397.973      0.000     linear      0.000      0.000      0.000
 -118.5000    34.5000    100.000    573.044    527.718       cvmh   4398.315   2524.129   2448.169     elygtl      0.000    527.718      0.000     linear      0.000      0.000      0.000
 -117.5000    33.5500    100.000    381.905    518.900       cvmh   5074.826   2788.256   2546.395     elygtl      0.000    518.900      0.000     linear      0.000      0.000      0.000
 -117.5000    35.5000    100.000    721.905    394.017       cvmh   4860.199   2866.500   2513.634     elygtl      0.000    394.017      0.000     linear      0.000      0.000      0.000
 -116.5000    34.4000    100.000    791.036    293.500       cvmh   4713.636   2738.400   2492.270     elygtl      0.000    293.500      0.000     linear      0.000      0.000      0.000
</pre>

## Examples Effect of Ely/Jordan GTL in vs30queries

<pre>
[ucvm@28d7188735e6 target]$ vs30_query -f /app/ucvm/conf/ucvm.conf -m cvms5 < vs30pts.txt
 -118.4810    34.3120    479.035
 -118.5000    34.5000    542.880
 -117.5000    33.5500   1488.633
 -117.5000    35.5000   1301.073
 -116.5000    34.4000   1297.697
[ucvm@28d7188735e6 target]$ vs30_query -f /app/ucvm/conf/ucvm.conf -m cvms5,elygtl:ely -z 0,350 < vs30pts.txt
 -118.4810    34.3120    209.404
 -118.5000    34.5000    276.783
 -117.5000    33.5500    313.116
 -117.5000    35.5000    246.636
 -116.5000    34.4000    200.306
[ucvm@28d7188735e6 target]$ vs30_query -f /app/ucvm/conf/ucvm.conf -m cvms5,elygtl:linear -z 0,350 < vs30pts.txt
 -118.4810    34.3120      0.000
 -118.5000    34.5000      0.000
 -117.5000    33.5500      0.000
 -117.5000    35.5000      0.000
 -116.5000    34.4000      0.000
</pre>

</pre>