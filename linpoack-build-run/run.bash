#!/bin/bash


#export OMP_PROC_BIND=TRUE
#export OMP_PLACES=cores
#export OMP_NUM_THREADS=1
#export OMP_NUM_THREADS=8
#mpirun -np 8 --map-by l3cache --mca btl self,vader xhpl
#mpirun -np 8 xhpl

#docker run --volume $(pwd) linpack mpirun --allow-run-as-root -np 8 xhpl


#docker run --volume $(pwd)/HPL.dat:/HPL.dat linpack mpirun --allow-run-as-root -np 8 xhpl

cat run.bash


#echo "mpi 0 - openmp 1"
#docker run --volume $(pwd)/HPL.dat.openmp:/HPL.dat -e OMP_NUM_THREADS=1 -e OPENBLAS_NUM_THREADS=1 linpack xhpl

#echo "mpi 0 - openmp 2"
#docker run --volume $(pwd)/HPL.dat.openmp:/HPL.dat -e OMP_NUM_THREADS=2 -e OPENBLAS_NUM_THREADS=2 linpack xhpl

#echo "mpi 0 - openmp 4"
#docker run --volume $(pwd)/HPL.dat.openmp:/HPL.dat -e OMP_NUM_THREADS=4 -e OPENBLAS_NUM_THREADS=4 linpack xhpl

echo ""
echo "mpi 0 - openmp 8"
docker run --volume $(pwd)/HPL.dat.openmp:/HPL.dat -e OMP_NUM_THREADS=8 -e OPENBLAS_NUM_THREADS=8 linpack xhpl

echo ""
echo "mpi 0 - openmp 16"
docker run --volume $(pwd)/HPL.dat.openmp:/HPL.dat -e OMP_NUM_THREADS=16 -e OPENBLAS_NUM_THREADS=16 linpack xhpl

echo ""
echo "mpi 2 - openmp 8"
docker run --volume $(pwd)/HPL.dat.mpi2:/HPL.dat -e OMP_NUM_THREADS=8 -e OPENBLAS_NUM_THREADS=8 linpack mpirun --allow-run-as-root --bind-to socket -np 2 xhpl

echo ""
echo "mpi 2 - openmp 4"
docker run --volume $(pwd)/HPL.dat.mpi2:/HPL.dat -e OMP_NUM_THREADS=4 -e OPENBLAS_NUM_THREADS=4 linpack mpirun --allow-run-as-root --bind-to socket -np 2 xhpl

echo ""
echo "mpi 4 - openmp 4"
docker run --volume $(pwd)/HPL.dat.mpi4:/HPL.dat -e OMP_NUM_THREADS=4 -e OPENBLAS_NUM_THREADS=4 linpack mpirun --allow-run-as-root --bind-to socket -np 4 xhpl

echo ""
echo "mpi 4 - openmp 2"
docker run --volume $(pwd)/HPL.dat.mpi4:/HPL.dat -e OMP_NUM_THREADS=2 -e OPENBLAS_NUM_THREADS=2 linpack mpirun --allow-run-as-root -np 4 xhpl

echo ""
echo "mpi 8 - openmp 1"
docker run --volume $(pwd)/HPL.dat.mpi8:/HPL.dat -e OMP_NUM_THREADS=1 -e OPENBLAS_NUM_THREADS=1 linpack mpirun --allow-run-as-root -np 8 xhpl

echo ""
echo "mpi 8 - openmp 2"
docker run --volume $(pwd)/HPL.dat.mpi8:/HPL.dat -e OMP_NUM_THREADS=2 -e OPENBLAS_NUM_THREADS=2 linpack mpirun --allow-run-as-root -np 8 xhpl

echo ""
echo "mpi 16 - openmp 1"
docker run --volume $(pwd)/HPL.dat.mpi16:/HPL.dat -e OMP_NUM_THREADS=1 -e OPENBLAS_NUM_THREADS=1 linpack mpirun --allow-run-as-root --use-hwthread-cpus -np 16 xhpl


