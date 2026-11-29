# Builds either modern app: docker compose up --build
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
ARG PROJECT
ARG PRICING=Pricing
WORKDIR /src
COPY . .
RUN dotnet publish "migrated/$PROJECT" -c Release -o /app -p:PricingUnderTest=$PRICING

FROM mcr.microsoft.com/dotnet/aspnet:10.0
ARG PROJECT
WORKDIR /app
COPY --from=build /app .
ENV APP_DLL=$PROJECT.dll
ENTRYPOINT ["sh", "-c", "exec dotnet $APP_DLL"]
