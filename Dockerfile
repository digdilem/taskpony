<<<<<<< HEAD
# Use the official Perl 5.38 Slim image (Debian Bookworm)
FROM perl:5.38-slim-bookworm

# 1. Install build tools and SQLite dev libraries
# 2. Install Starman and Carton
# 3. Clean up the compiler and cache to keep the image slim
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    build-essential \
    libsqlite3-dev && \
    cpanm --notest Carton Starman && \
    rm -rf /var/lib/apt/lists/* /root/.cpanm
=======
# --- Stage 1: The Builder ---
FROM perl:5.38 AS builder

# Install system dependencies needed for building/compiling
RUN apt-get update && apt-get install -y \
    build-essential \
    libsqlite3-dev \
    && rm -rf /var/lib/apt/lists/*

RUN cpanm --notest Carton
>>>>>>> origin/main

WORKDIR /opt/taskpony
COPY cpanfile cpanfile.snapshot* ./

<<<<<<< HEAD
# Copy dependency files first for better Docker layer caching
COPY cpanfile* ./

# Install app dependencies via Carton
# This will now succeed because build-essential is present
RUN carton install

# Copy the rest of your application code
=======
# Install dependencies into a local directory (local/)
RUN carton install --deployment

# --- Stage 2: The Hardened Runtime ---
# Using the Docker Hardened Image (DHI) for Perl
FROM dhi.io/perl:5.38-slim

# If not using DHI, use: FROM perl:5.38-slim
WORKDIR /opt/taskpony

# Copy only the pre-installed Perl libraries from the builder
COPY --from=builder /opt/taskpony/local /opt/taskpony/local
COPY --from=builder /usr/local/bin /usr/local/bin

# Copy only necessary application files
>>>>>>> origin/main
COPY static/ static/
COPY taskpony.psgi taskpony.psgi
COPY README.md README.md

<<<<<<< HEAD
# Set environment paths so Perl finds the libraries installed by Carton
ENV PERL5LIB="/opt/taskpony/local/lib/perl5"
ENV PATH="/opt/taskpony/local/bin:${PATH}"

# Starman runs on port 5000 by default in this config
EXPOSE 5000

# Sticking with plackup for lower memory use and for the single-threaded nature of the app
#CMD ["carton", "exec", "starman", "--port", "5000", "--workers", "2", "--preload-app", "taskpony.psgi"]
CMD ["carton", "exec", "plackup", "-p", "5000", "taskpony.psgi"]

# End of file
=======
# Set environment so Perl knows where to find the 'carton' libraries
ENV PERL5LIB="/opt/taskpony/local/lib/perl5"
ENV PATH="/opt/taskpony/local/bin:${PATH}"

EXPOSE 5000

# Run as a non-root user (Standard practice for hardened images)
USER 1000

CMD ["plackup", "-p", "5000", "taskpony.psgi"]
>>>>>>> origin/main
