## CVM-H GTL
CVM-H is a cell-based velocity model with two different resultion areas. The LA Basin area is discretized at 250x250mx100m, and the background region is 1kmx1kmx500m resolution.

The are three CVM-H GTL modes, which include:
1. Default - no GTL. The CVM-H model has limited areas with low (<500m/s) Vs values. This is the default mode.
2. CVM-S4 GTL. Users can edit the UCVM.conf file and set a parameter (cvmh_param=USE_GTL,True). When this is set true, CVM-H will return different material properties for the top cell. The properties it returns are based on data extracted from the CVM-S4 model, which has more detailed GTL information.
3. Ely/Jordan : Ely - Users can 
4. Ely/Jordan : Linear - 