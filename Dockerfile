FROM golang:alpine AS build

RUN CGO_ENABLED=0 go install charm.land/glow/v3@latest

FROM gcr.io/distroless/static

COPY --from=build /go/bin/glow /usr/local/bin/glow

WORKDIR /workspace

ENTRYPOINT ["glow"]
