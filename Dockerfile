FROM ubuntu:20.04

RUN apt-get update && \
    DEBIAN_FRONTEND=noninteractive apt-get install -y \
    git \
    build-essential \
    wget

RUN git clone https://github.com/pjreddie/darknet

WORKDIR /darknet

RUN make

RUN wget https://pjreddie.com/media/files/yolov3.weights

COPY wrapper.sh /darknet/wrapper.sh
RUN chmod +x /darknet/wrapper.sh

ENTRYPOINT ["./wrapper.sh"]
