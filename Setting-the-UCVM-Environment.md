During UCVM installation, a script is created that will setup required environment variables used by the UCVM software. Typically, users will add this script to their .bashrc or .cshrc file, so the environment is setup before they invoke UCVM commands.

## Defining them using the UCVM setup script
Example instructions from the UCVM installation include:
<pre>
Done installing UCVM!

Thank you for installing UCVM.
Now edit your ~/.bashrc file to call /scratch/00329/tg456034/ucvm_257/conf/ucvm_env.sh 

   source /scratch/00329/tg456034/ucvm_257/conf/ucvm_env.sh 

This will set the required UCVM environment variables.
Then log out, and log in, move to tests directory, and run the tests
</pre>

## UCVM Environment Variables
If you have errors running UCVM commands, make sure these two environment variables used by the UCVM software are set in your environment.

export UCVM_SRC_PATH=$WORK/ucvm_src/ucvm
export UCVM_INSTALL_PATH=$WORK/ucvm_257