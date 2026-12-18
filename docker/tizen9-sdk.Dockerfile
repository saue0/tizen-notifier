# Build image for Tizen 9.0 .NET apps (TFM net6.0-tizen9.0): .NET 6 SDK + Samsung's Tizen workload.
# The bullseye dotnet image has no unzip (the workload installer needs it), and the bullseye-security
# package URL is 404, so install the last bullseye unzip directly from the Debian pool.
FROM mcr.microsoft.com/dotnet/sdk:6.0
RUN curl -sL -o /tmp/unzip.deb https://deb.debian.org/debian/pool/main/u/unzip/unzip_6.0-26+deb11u1_amd64.deb \
 && dpkg -i /tmp/unzip.deb >/dev/null && rm /tmp/unzip.deb
RUN curl -sSL https://raw.githubusercontent.com/Samsung/Tizen.NET/main/workload/scripts/workload-install.sh | bash
