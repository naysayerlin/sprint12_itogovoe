FROM golang:1.25.5

WORKDIR /usr/src/app/sprint12_itogovoe

COPY . .

RUN go mod tidy

RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o ./itogovoe

CMD ["./itogovoe"] 