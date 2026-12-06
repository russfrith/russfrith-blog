# Pinned to the .NET 11.0.100 SDK (runtime 11.0.0) by tag and digest.
FROM mcr.microsoft.com/dotnet/sdk:11.0.100@sha256:df45bb838cf806ad4436aac1bf2246187824dd6b87c7c6d08b35238a33a57112
ENV DOTNET_CLI_TELEMETRY_OPTOUT=1 \
    DOTNET_NOLOGO=1
WORKDIR /src
COPY . .
ENTRYPOINT ["bash", "/src/run.sh"]
