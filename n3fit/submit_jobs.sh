#!/bin/bash

for (( IREP=0; IREP<130; IREP++ ))
do
   sed -e "s/IREP/$IREP/" run.sh > ./runscripts/run-${IREP}.sh
   chmod +x ./runscripts/run-${IREP}.sh
   sed -e "s/RUNSCRIPT/run-$IREP.sh/" jobsub > ./jobsubscripts/jobsub-${IREP}
   condor_submit ./jobsubscripts/jobsub-${IREP}
done
