from golang:1.25-alpine as builder

workdir /app

copy main.go go.mod .

run go build -o build/main main.go

from scratch as final

workdir /app

expose 8080

copy --from=builder /app/build/main .

cmd ["./main"]