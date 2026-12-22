#stable Debian base image

FROM debian:bookworm-slim

# Install the application's runtime dependencies
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        bash \
        fortune-mod \
        fortunes-min \
        cowsay \
        netcat-openbsd \
        ca-certificates && \
    rm -rf /var/lib/apt/lists/*

# Debian installs fortune and cowsay under /usr/games
ENV PATH="/usr/games:${PATH}"

# Create a dedicated non-root application user
RUN useradd --system --create-home --home-dir /app \
    --shell /usr/sbin/nologin wisecow

# Set the application working directory
WORKDIR /app

# Copy the application script with correct ownership
COPY --chown=wisecow:wisecow wisecow.sh /app/wisecow.sh

# Make the script executable
RUN chmod 755 /app/wisecow.sh

# Run the application as a non-root user
USER wisecow

# Document the application's listening port
EXPOSE 4499

# This will Start the  application(wiscow-devops)
CMD ["/app/wisecow.sh"]


