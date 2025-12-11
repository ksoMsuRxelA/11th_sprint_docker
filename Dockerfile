FROM golang:1.22

WORKDIR usr/src/app

COPY . .

RUN go mod tidy

RUN go test ./...

RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o /my-app

CMD ["/my-app"]
