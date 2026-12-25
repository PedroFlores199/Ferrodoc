#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
command -v dotnet >/dev/null || { echo "Instala el SDK de .NET 10: https://dotnet.microsoft.com/download/dotnet/10.0"; exit 1; }
npm ci --prefix web
npm run build --prefix web
mkdir -p src/Ferrodoc.Api/wwwroot/samples
cp -R web/dist/. src/Ferrodoc.Api/wwwroot/
cp samples/* src/Ferrodoc.Api/wwwroot/samples/
dotnet run --project src/Ferrodoc.Api --urls http://127.0.0.1:5080
