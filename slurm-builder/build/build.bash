#!/usr/bin/bash

#export RPM_BUILD_ROOT=$HOME # here /root

# set up working tree manually, so it is distribution agnoistic
# else builds in /usr/src on openSUSE
# https://stackoverflow.com/questions/23965958/how-to-change-rpmbuild-default-directory-from-root-rpmbuild-directory-to-other
#mkdir -p /root/rpmbuild/{BUILD,BUILDROOT,RPMS,SOURCES,SPECS,SRPMS}


BuilderOptions=$1

function BuildSLURMrpms
{

Version=$1
rpmbuild -ta "$Version.tar.bz2" --with slurmrestd 2>&1 > /build/build-$Version.log

if grep -q "openSUSE Leap" /etc/os-release ; then
  mv "/usr/src/packages" "/build/packages-$Version"
elif grep -q "Rocky Linux" /etc/os-release ; then
  mv "/root/rpmbuild" "/build/rpmbuild-$Version"
fi

}

cd /build

if [ "$BuilderOptions" == "" ] ;
then

## get all possible slurm archives
SLURMarchivesStr=$(ls slurm-*.tar.bz2)
## split by space
SLURMarchives=($(echo "$SLURMarchivesStr" | tr ' ' '\n'))

for Entry in "${SLURMarchives[@]}"
do
Entry=${Entry::-8}
BuildSLURMrpms $Entry
done

else

Entry=""
if [[ $BuilderOptions == *".tar.bz2" ]] ;
then
Entry=${Entry::-8}
else
Entry=$BuilderOptions
fi
BuildSLURMrpms $Entry

fi
