FROM ubuntu:latest
RUN apt-get update && apt-get install -y \
    build-essential \
    cmake \
    git \
    wget \
    libboost-all-dev \
    libssl-dev \
    && rm -rf /var/lib/apt/lists/*

RUN git clone https://github.com/pjreddie/darknet &&\
    cd darknet &&\
    make &&\
    wget https://data.pjreddie.com/files/yolov3.weights

WORKDIR /darknet

ENTRYPOINT ["sh","-c", \
"wget -O input.jpg \"$1\" && \
 ./darknet detect cfg/yolov3.cfg yolov3.weights input.jpg", \
"entrypoint"]