## GTL Configurations
There are multiple GTL settings within ucvm, and the behavior of various combinations is not obvious. The following plots show the impact of various plotting configurations.



### Show that the CVM-H USE_1D background model flag in ucvm.conf has effect
The user can specify a CVM-H configuration flag that enables or disables use of a 1D background model. We run ucvm_query twice, for a point outside the cvm-h region, and show that the flag takes effect. The default CVM-H flag is not to use a 1D background model. We expect ucvm to return material properties for regions outside of the CVM-H region when the 1D background model is true.

We called ucvm_query this way:
<pre>
./bin/ucvm_query -f ./conf/ucvm.conf -m cvmh -c gd < ./tests/inputs/ucvm_socal_test_pts.txt > ucvm_cvmh_depth_1dtrue_results.txt
</pre>

We ran this query without 1D bkg by setting conf/ucvm.conf file flag this way:
<pre>
cvmh_param=USE_1D_BKG,False
cvmh_param=USE_GTL,False
</pre>

We ran this query with 1D bkg by setting conf/ucvm.conf file flag this way:
<pre>
cvmh_param=USE_1D_BKG,True
cvmh_param=USE_GTL,False
</pre>

We posted the results on a SCEC Website at:
* [1D_BKG_True](http://hypocenter.usc.edu/research/ucvmc/cvmh_1d_bkg_flag/ucvm_cvmh_depth_1dtrue_results.txt)
* [1D_BKG_False](http://hypocenter.usc.edu/research/ucvmc/cvmh_1d_bkg_flag/ucvm_cvmh_depth_1dfalse_results.txt)