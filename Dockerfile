FROM mcr.microsoft.com/dotnet/runtime:9.0

RUN apt update && apt install unzip

WORKDIR /app
ADD https://wizards.cdn.spacestation14.com/fork/wizards/version/9a4247c609e93925b66495cde9c56ee1a0d51f1e/file/SS14.Server_linux-x64.zip .
RUN unzip SS14.Server_linux-x64.zip && rm SS14.Server_linux-x64.zip
RUN chmod +x Robust.Server
CMD /app/Robust.Server
