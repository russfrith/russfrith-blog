# The repro runs entirely inside the official .NET SDK image. The "-aot" flavor
# is the same SDK plus the native toolchain that Native AOT needs on Linux, so
# nothing else is installed here. The sources are mounted at run time rather
# than copied in (see docker-compose.yml), so the image never goes stale.
#
# SDK_IMAGE is pinned by tag and digest. Override it to try another SDK.
ARG SDK_IMAGE=mcr.microsoft.com/dotnet/sdk:10.0.404-noble-aot@sha256:c043e5bd97f76f9dd14a5152303f54d4dd65b7c1114019d28a75829d9c32b6c8
FROM ${SDK_IMAGE}

# Recorded in results/<version>/environment.md.
ARG SDK_IMAGE
ENV SDK_IMAGE=${SDK_IMAGE} \
    DOTNET_CLI_TELEMETRY_OPTOUT=1 \
    DOTNET_NOLOGO=1 \
    DOTNET_SKIP_FIRST_TIME_EXPERIENCE=1

ENTRYPOINT ["bash", "/repro/repro.sh"]
