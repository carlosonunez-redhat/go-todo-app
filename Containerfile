FROM quay.io/projectquay/golang:1.24 AS build
RUN mkdir /work
COPY . /work
WORKDIR /work
RUN go build -o /work/app golang-todo-app
ENTRYPOINT [ "/work/app" ]
