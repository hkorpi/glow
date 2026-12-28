FROM golang:alpine AS build

RUN CGO_ENABLED=0 go install charm.land/glow/v3@latest

FROM alpine:3.22

ARG UID=1000
ARG GID=1000

RUN apk add --no-cache ca-certificates \
    && addgroup -S -g "$GID" glow \
    && adduser -S -u "$UID" -G glow glow

COPY --from=build /go/bin/glow /usr/local/bin/glow

USER glow
WORKDIR /workspace

ENTRYPOINT ["glow"]
