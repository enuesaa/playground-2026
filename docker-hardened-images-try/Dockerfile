FROM golang:1.27 AS builder

WORKDIR /app
COPY . .
RUN CGO_ENABLED=0 go build -o /server .


FROM dhi.io/static:20250419-debian13

COPY --from=builder /server /server
EXPOSE 8080
ENTRYPOINT ["/server"]
