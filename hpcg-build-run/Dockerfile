FROM opensuse/leap:15.6

RUN zypper clean
RUN zypper ref
RUN zypper install -y gcc gcc-fortran gcc-c++ make
RUN zypper install -y bash wget tar gzip bzip zlib zlib-devel
RUN zypper install -y pmix
RUN zypper install -y pmix-headers
RUN zypper install -y python3

WORKDIR /tmp

# never had luck with the system openmpi
RUN wget https://download.open-mpi.org/release/open-mpi/v5.0/openmpi-5.0.10.tar.gz
RUN tar xfz openmpi-5.0.10.tar.gz
WORKDIR /tmp/openmpi-5.0.10
RUN ./configure --prefix=/root/openmpi
RUN make -j
RUN make install

ENV LD_LIBRARY_PATH=/root/openmpi/lib
ENV PATH=/root/openmpi/bin:$PATH

WORKDIR /root
## get the code
RUN wget https://www.hpcg-benchmark.org/downloads/hpcg-3.1.tar.gz
RUN tar xfz hpcg-3.1.tar.gz
WORKDIR /root/hpcg-3.1
RUN make arch=Linux_MPI

# update path
ENV PATH=/root/hpcg-3.1/bin:$PATH

WORKDIR /work

## docker build . -t hpcg
