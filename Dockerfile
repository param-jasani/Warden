FROM rust:latest

WORKDIR /app

# Install protobuf compiler and other dependencies
RUN apt-get update && apt-get install -y \
    protobuf-compiler \
    libprotobuf-dev \
    ca-certificates \
    netcat-openbsd \
    && rm -rf /var/lib/apt/lists/*

# Copy workspace and build the warden-cli release binary
COPY . .
RUN cargo build --release

# Runtime: use the built binary directly
ENV RUST_LOG=info
ENTRYPOINT ["/app/target/release/warden"]
