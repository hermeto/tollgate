# Runtime image used by GoReleaser (dockers_v2). Binaries are prebuilt per platform.
# Base: distroless static, non-root, pinned by digest (linux/amd64 and linux/arm64).
FROM gcr.io/distroless/static-debian13:nonroot@sha256:8ce6dd87e9823c5b48dcfb2c8604714ccb351ce59607327bcc4957448da279b5
ARG TARGETPLATFORM
COPY ${TARGETPLATFORM}/tollgate /usr/bin/tollgate
USER 65532:65532
ENTRYPOINT ["/usr/bin/tollgate"]
