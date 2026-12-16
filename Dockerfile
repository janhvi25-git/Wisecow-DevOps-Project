
# Use Ubuntu as the base image
FROM ubuntu:24.04

# Set working directory
WORKDIR /app

# Install application dependencies
RUN apt-get update && apt-get install -y \
    bash \
    fortune-mod \
    fortunes-min \
    cowsay \
    netcat-openbsd \
    && rm -rf /var/lib/apt/lists/*

# Add game utilities to PATH
ENV PATH="/usr/games:${PATH}"

# Copy the existing application script into the container
COPY wisecow.sh /app/wisecow.sh

# Give execute permission
RUN chmod +x /app/wisecow.sh

# Application port
EXPOSE 4499

# Start the application
CMD ["/app/wisecow.sh"]

# Use Ubuntu as the base image
FROM ubuntu:24.04

# Set working directory
WORKDIR /app

# Install application dependencies
RUN apt-get update && apt-get install -y \
    bash \
    fortune-mod \
    fortunes-min \
    cowsay \
    netcat-openbsd \
    && rm -rf /var/lib/apt/lists/*

# Add game utilities to PATH
ENV PATH="/usr/games:${PATH}"

# Copy the existing application script into the container
COPY wisecow.sh /app/wisecow.sh

# Give execute permission
RUN chmod +x /app/wisecow.sh

# Application port
EXPOSE 4499

# Start the application
CMD ["/app/wisecow.sh"]
