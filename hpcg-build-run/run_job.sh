#!/bin/bash

docker run --volume $(pwd):/work hpcg mpirun --allow-run-as-root -np 8 xhpcg
