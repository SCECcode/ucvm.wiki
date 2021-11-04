### ucvm_setup.py messages
As the ucvm_setup.py script, it prints user instructions to the screen. These can be hard to read or capture while the script is running. These two messages are information messages. If the user follows the installation process as described, these messages can be ignored and UCVM will still be usable. These messages are potentially relevant for  advanced users that want to make use of libraries used by UCVM that installed during UCVM process. These message are shown below:

The following message in associated with the fast-courier transfer library the UCVM installs and uses:
<pre>
----------------------------------------------------------------------
Libraries have been installed in:
   /home/scec-00/maechlin/t1/lib/fftw/lib

If you ever happen to want to link against installed libraries
in a given directory, LIBDIR, you must either use libtool, and
specify the full pathname of the library, or use the `-LLIBDIR'
flag during linking and do at least one of the following:
   - add LIBDIR to the `LD_LIBRARY_PATH' environment variable
     during execution
   - add LIBDIR to the `LD_RUN_PATH' environment variable
     during linking
   - use the `-Wl,-rpath -Wl,LIBDIR' linker flag
   - have your system administrator add LIBDIR to `/etc/ld.so.conf'

See any operating system documentation about shared libraries for
more information, such as the ld(1) and ld.so(8) manual pages.
----------------------------------------------------------------------
</pre>

The following message is associated with the USGS Bay Area model which is installed as port of the UCVM platform. 
<pre>
----------------------------------------------------------------------
Libraries have been installed in:
   /home/scec-00/maechlin/t1/model/cencal/lib

If you ever happen to want to link against installed libraries
in a given directory, LIBDIR, you must either use libtool, and
specify the full pathname of the library, or use the `-LLIBDIR'
flag during linking and do at least one of the following:
   - add LIBDIR to the `LD_LIBRARY_PATH' environment variable
     during execution
   - add LIBDIR to the `LD_RUN_PATH' environment variable
     during linking
   - use the `-Wl,-rpath -Wl,LIBDIR' linker flag
   - have your system administrator add LIBDIR to `/etc/ld.so.conf'

See any operating system documentation about shared libraries for
more information, such as the ld(1) and ld.so(8) manual pages.
----------------------------------------------------------------------
</pre>

### Setting Required Environment Variables
The default UCVM environment uses a bash shell. For UCVM to find the executables,
a number of shell environment variables must be set. These are set in a UCVM script in
(ucvm_install_dir/conf/.)
When run, this script will set the following variables needed by UCVM.
<pre>
# UCVM Install Cmds
LD_LIBRARY_PATH=/home/scec-00/username/t1/lib/euclid3/lib:$LD_LIBRARY_PATH
LD_LIBRARY_PATH=/home/scec-00/username/t1/lib/proj-5/lib:$LD_LIBRARY_PATH
LD_LIBRARY_PATH=/home/scec-00/username/t1/model/cvms426/lib:$LD_LIBRARY_PATH
LD_LIBRARY_PATH=/home/scec-00/username/t1/model/cencal/lib:$LD_LIBRARY_PATH
export LD_LIBRARY_PATH
UCVM_INSTALL_PATH=/home/scec-00/maechlin/t1
export UCVM_INSTALL_PATH
#
PYTHONPATH=${PYTHONPATH}:/home/scec-00/username/t3/utilities:/home/scec-00/username/t1/utilities/pycvm
export PYTHONPATH
</pre>

To ensure this script is run, we recomments users call this script in their .bashrc file, by adding this entry:
Then make the setting take effect by typing:

%source .bashrc

or by logging out of your account and logging back in. You should confirm the variables are set by typing:
% env

and confirming these UCVM variables are listed:
### Confirm UCVM MPI utilities (optional)
UCVM contains MPI codes for building large meshes and for retrieving basin depths
using parallel codes and  You can confirm the MPI utilities were correctly built and installed using examples in examples/programs. They are designed to run on USC's hpc cluster.

### UCVM is ready for use
A description of the basic UCVM commands can be found in the UCVM wiki: [UCVM Command Reference](https://github.com/SCECcode/ucvm/wiki/Command-Reference)
