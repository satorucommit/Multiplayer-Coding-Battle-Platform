FROM ubuntu:22.04

# Install required languages and tools
RUN apt-get update && apt-get install -y \
    python3.11 \
    python3-pip \
    nodejs \
    npm \
    g++ \
    openjdk-17-jdk \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Create non-root user for security
RUN useradd -m -u 1000 coderunner

# Create working directory
WORKDIR /app

# Copy runner script
COPY runner.sh /app/runner.sh
COPY server.js /app/server.js
RUN chmod +x /app/runner.sh

# Install Node.js dependencies
RUN npm install express body-parser

# Set resource limits
ENV NODE_OPTIONS="--max-old-space-size=256"

# Switch to non-root user
USER coderunner

# Expose port
EXPOSE 3000

# Start server
CMD ["node", "server.js"]
