FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src

COPY GroceryListApi/GroceryListApi.csproj GroceryListApi/
COPY GroceryListApi/packages.lock.json GroceryListApi/
RUN dotnet restore GroceryListApi/GroceryListApi.csproj

COPY . .
RUN dotnet publish GroceryListApi/GroceryListApi.csproj \
    -c Release -o /app/publish --no-restore

FROM mcr.microsoft.com/dotnet/aspnet:10.0 AS runtime
WORKDIR /app
COPY --from=build /app/publish .

ENV ASPNETCORE_URLS=http://+:8080
EXPOSE 8080
USER $APP_UID
ENTRYPOINT ["dotnet", "GroceryListApi.dll"]
