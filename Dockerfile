# Static build (CGO_ENABLED=0) and shell-free runtime. Images pinned by tag and digest (D14).
# Builder runs on the build platform and cross-compiles for TARGETOS/TARGETARCH:
# the multi-architecture image (amd64, arm64) needs no emulation.
FROM --platform=$BUILDPLATFORM golang:1.27.5-trixie@sha256:7431b4b97b9492df0caa432bb1ea7f2c82c7018d2f7a19ae682695d521b74ac2 AS builder
ARG TARGETOS
ARG TARGETARCH
# Release shown in the page footer and logged at startup: the CI passes the git tag (vX.Y.Z).
ARG VERSION=dev
WORKDIR /src
COPY go.mod ./
COPY cmd ./cmd
COPY internal ./internal
RUN CGO_ENABLED=0 GOOS=$TARGETOS GOARCH=$TARGETARCH go build -trimpath -ldflags="-s -w -X bashtransfer/internal/server.Version=${VERSION}" -o /out/bashtransfer ./cmd/bashtransfer

FROM gcr.io/distroless/static-debian13:nonroot@sha256:8ce6dd87e9823c5b48dcfb2c8604714ccb351ce59607327bcc4957448da279b5
COPY --from=builder /out/bashtransfer /bashtransfer
USER nonroot:nonroot
EXPOSE 8080
# Runtime has no shell or curl: the binary checks itself (GET / on BASHT_LISTEN, loopback only).
HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 CMD ["/bashtransfer", "-healthcheck"]
ENTRYPOINT ["/bashtransfer"]
