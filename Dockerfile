FROM golang:alpine AS build

RUN CGO_ENABLED=0 go install charm.land/glow/v3@latest

FROM gcr.io/distroless/static

ARG UID=1000
ARG GID=1000

COPY --from=build /go/bin/glow /usr/local/bin/glow

USER ${UID}:${GID}
WORKDIR /workspace

ENTRYPOINT ["glow"]
