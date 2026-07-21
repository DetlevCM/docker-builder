FROM opensuse/leap:15.6

RUN zypper clean
RUN zypper ref -f
RUN zypper update -y


RUN zypper install -y python3 python3-pip fio

WORKDIR /work

#RUN python3 -m venv /work/env-bench-fio
#RUN source /work/env-bench-fio/bin/activate

RUN pip install fio-plot

WORKDIR /work

RUN cat << EOF >> /root/run.bash
#source /work/env-bench-fio/bin/activate
cd /work/run
bench-fio ./benchmark.ini

rm -rf ./FIOJOB.*

fio-plot -i benchmark/4k/ -T test -r randread  -N
fio-plot -i benchmark/4k/ -T test -r randread  -l
fio-plot -i benchmark/4k/ -T test -r randread  -L -t lat
fio-plot -i benchmark/4k/ -T test -r randread  -H
#fio-plot -i benchmark/4k/ -T test -r randread -g -t iops lat

fio-plot -i benchmark/4k/ -T test -r randwrite  -N
fio-plot -i benchmark/4k/ -T test -r randwrite  -l
fio-plot -i benchmark/4k/ -T test -r randwrite  -L -t lat
fio-plot -i benchmark/4k/ -T test -r randwrite  -H
#fio-plot -i benchmark/4k/ -T test -r randwrite -g -t iops lat

chmod -R a+r ./*
EOF

#RUN chmox u+x /work/run.bash

## debug
#ENTRYPOINT bash
ENTRYPOINT bash /root/run.bash

##
## docker build . -f Dockerfile -t opensuse.15:fio-plot
## docker run -it  --volume ./run:/work opensuse.15:fio-plot
## docker run  --volume ./run:/work opensuse.15:fio-plot
## docker run  --volume ./run:/work --volume ./benchmark.ini:/work/benchmark.ini opensuse.15:fio-plot
