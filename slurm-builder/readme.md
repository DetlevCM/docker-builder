# Notes

Different containers use the same build script and build directory, there is currently no distinction in log files or output files.
The script will build either a single or multiple slurm versions from the .tar.bz2 archives, using rpmbuild with a minimum of parameters/options.

The slurm source code archive available from https://github.com/SchedMD/slurm/releases needs to be placed in the build directory.

## Rocky 10.0

Minimum version of slurm is 26.05.0 for Rocky 10.0 as earlier versions need http-parser.
(RPM can be downloaded for Rocky 9 and used. Not recommended, do at your own risk.)


### Know Warnings

```log
configure: WARNING: unable to locate NUMA memory affinity functions
configure: WARNING: unable to locate jwt library
configure: WARNING: unable to locate libhttp_parser library
configure: WARNING:
Unable to locate HDF5 compilation helper scripts 'h5cc' or 'h5pcc'.
Please specify --with-hdf5=<LOCATION> as the full path to h5cc or h5pcc.
HDF5 support is being disabled (equivalent to --with-hdf5=no).

configure: WARNING: unable to locate libnvidia-ml.so and/or nvml.h
configure: WARNING: unable to locate librocm_smi64.so and/or rocm_smi.h
configure: WARNING: unable to locate libze_loader.so and/or ze_api.h
configure: WARNING: support for pmix is disabled by default
configure: WARNING: unable to locate 1.5.7+ s2n library
configure: WARNING: cannot build sview without gtk library
configure: WARNING: HPE Slingshot: unable to locate libcxi/libcxi.h
configure: WARNING: unable to build man page html files without man2html
```

## Leap 16.0

Tested for minimum version of SLURM 26.05.0

### Known Warnings

```log
configure: WARNING: unable to locate jwt library
configure: WARNING: unable to locate llhttp parser library
configure: WARNING: unable to locate ofed installation
configure: WARNING:
Unable to locate HDF5 compilation helper scripts 'h5cc' or 'h5pcc'.
Please specify --with-hdf5=<LOCATION> as the full path to h5cc or h5pcc.
HDF5 support is being disabled (equivalent to --with-hdf5=no).

configure: WARNING: unable to locate libnvidia-ml.so and/or nvml.h
configure: WARNING: unable to locate librocm_smi64.so and/or rocm_smi.h
configure: WARNING: unable to locate libze_loader.so and/or ze_api.h
configure: WARNING: support for pmix is disabled by default
configure: WARNING: unable to locate 1.5.7+ s2n library
configure: WARNING: cannot build sview without gtk library
configure: WARNING: HPE Slingshot: unable to locate libcxi/libcxi.h
configure: WARNING: unable to build man page html files without man2html

```
