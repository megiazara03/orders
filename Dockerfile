# Stage 1: Restore and publish .NET 8 application
FROM mcr.microsoft.com/dotnet/sdk:8.0-alpine AS builder
WORKDIR /src
COPY orders.csproj ./
RUN dotnet restore
COPY Program.cs ./
RUN dotnet publish -c Release -o /app/publish --no-restore /p:UseAppHost=false

# Stage 2: Minimal ASP.NET Core runtime
FROM mcr.microsoft.com/dotnet/aspnet:8.0-alpine AS runner
WORKDIR /app
ENV ASPNETCORE_URLS=http://+:3006 \
    DOTNET_EnableDiagnostics=0

COPY --from=builder /app/publish .
USER app
EXPOSE 3006
ENTRYPOINT ["dotnet", "orders.dll"]

MAINTAINER test-error
