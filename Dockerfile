FROM node:22-alpine

# Install required packages
RUN apk add --no-cache \
    bash \
    ca-certificates \
    git

# Enable Corepack (comes with modern Node)
RUN corepack enable

# Create workspace
WORKDIR /workspace

# Copy build script
COPY build.sh /usr/local/bin/build.sh

RUN chmod +x /usr/local/bin/build.sh

ENTRYPOINT ["/usr/local/bin/build.sh"]