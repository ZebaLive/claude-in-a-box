# MinIO no longer publishes images (minio/minio, minio/mc, quay.io/minio/*), so build from source.
FROM golang:1.25-alpine AS build
RUN go install github.com/minio/minio@latest && go install github.com/minio/mc@latest

FROM alpine:3.22
COPY --from=build /go/bin/minio /go/bin/mc /usr/bin/
ENTRYPOINT ["minio"]
