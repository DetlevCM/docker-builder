FROM opensuse/leap:15.6

RUN zypper clean
RUN zypper ref
RUN zypper install -y gcc gcc-fortran gcc-c++ make
RUN zypper install -y bash wget tar gzip bzip zlib
RUN zypper install -y pmix
RUN zypper install -y zlib-devel
RUN zypper install -y awk
#RUN zypper install -y python3
RUN zypper install -y perl

ARG LD_LIBRARY_PATH

WORKDIR /root
WORKDIR /tmp

# never had luck with the system openmpi
RUN wget https://download.open-mpi.org/release/open-mpi/v5.0/openmpi-5.0.10.tar.gz
RUN tar xfz openmpi-5.0.10.tar.gz
WORKDIR /tmp/openmpi-5.0.10

RUN ./configure --prefix=/root/openmpi
RUN make -j
RUN make install

WORKDIR /tmp

# OpenBLAS 0.3.27 is comparable to past runs
RUN wget https://github.com/OpenMathLib/OpenBLAS/releases/download/v0.3.33/OpenBLAS-0.3.33.tar.gz
RUN tar xfz OpenBLAS-0.3.33.tar.gz
WORKDIR /tmp/OpenBLAS-0.3.33

RUN make USE_OPENMP=1 NUM_THREADS=256 -j PREFIX=/root/OpenBLAS
RUN make USE_OPENMP=1 NUM_THREADS=256 PREFIX=/root/OpenBLAS install

WORKDIR /root

# get linpack
RUN wget https://www.netlib.org/benchmark/hpl/hpl-2.3.tar.gz
RUN tar xfz hpl-2.3.tar.gz
WORKDIR /root/hpl-2.3
COPY Make.Linux_OpenBLAS /root/hpl-2.3/Make.Linux_OpenBLAS
RUN make arch=Linux_OpenBLAS

# update path
#ARG LD_LIBRARY_PATH=/root/openmpi/lib:/root/OpenBLAS/lib
ENV LD_LIBRARY_PATH=/root/openmpi/lib:/root/OpenBLAS/lib:$LD_LIBRARY_PATH
ENV PATH=/root/hpl-2.3/bin/Linux_OpenBLAS:/root/openmpi/bin:$PATH

WORKDIR /


## docker build . -t linpack
