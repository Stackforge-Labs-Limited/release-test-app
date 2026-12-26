FROM golang:1.26-alpine AS build
WORKDIR /src
COPY go.mod main.go ./
RUN go vet ./... && CGO_ENABLED=0 go build -o /app .

FROM alpine:3.22
COPY --from=build /app /app
USER 65534
EXPOSE 3000
CMD ["/app"]
