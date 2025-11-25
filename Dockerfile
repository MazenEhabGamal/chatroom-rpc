# Stage 1: Build the Go binary
FROM golang:1.25 AS builder
WORKDIR /app
COPY . .
RUN go mod tidy
RUN go build -o server server.go
# Stage 2: Create a small final image
FROM alpine:latest

WORKDIR /root/

COPY --from=builder /app/server .

EXPOSE 1234

CMD ["./server"]
