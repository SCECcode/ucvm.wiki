1. [ucvm_query Parameters](#parameters)
2. [UCVM Programs](#programs)
3. [Utilities](#utilities)
4. [C API](#api)
4. [Tests](#tests)

# Parameters
The ucvm_query has both basic, and advanced parameters, as shown in the UCVM. In this section, we describe the common, and less common parameters in the ucvm_query command.

A manual page description is shown by typing ucvm_query -H

<pre>
% ucvm_query -H

returns

(base) [maechlin@discovery1 ~]$ ucvm_query -H
Usage: ucvm_query [-m models<:ifunc>] [-p user_map] [-c coordtype] [-f config] [-z zmin,zmax] [-b] < file.in

Flags:
	-h This help message.
	-H Detail help message.
	-m Comma delimited list of crustal/GTL models to query in order
	   of preference. GTL models may optionally be suffixed with ':ifunc'
	   to specify interpolation function.
	-c Z coordinate mode: geo-depth (gd, default), geo-elev (ge).
	-f Configuration file. Default is ./ucvm.conf.
	-p User-defined map to use for elevation and vs30 data.
	-v Display model version information only.
	-z Optional depth range for gtl/crust interpolation.

	-b Optional output in json format

	-l Optional input lon,lat,Z(depth/elevation)

Input format is:
	lon lat Z

Output format is:
	lon lat Z surf vs30 crustal cr_vp cr_vs cr_rho gtl gtl_vp gtl_vs gtl_rho cmb_algo cmb_vp cmb_vs cmb_rho

Notes:
	- If running interactively, type Cntl-D to end input coord list.

Version: 21.10.0

Installed Resources:
          1d : crustal model
       bbp1d : crustal model
    cmuetree : crustal model
       1dgtl : gtl
      elygtl : gtl
       cvms5 : crustal model
         cca : crustal model
       cs173 : crustal model
      cs173h : crustal model
      linear : ifunc
         ely : ifunc
        ucvm : map
        yong : map
 model_etree : model i/f
 model_patch : model i/f
   map_etree : map i/f

</pre>

## UCVM Programs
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
