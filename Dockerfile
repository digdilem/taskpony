# syntax=docker/dockerfile:1

ARG PERL_VERSION=5.42

FROM perl:${PERL_VERSION}-slim-trixie AS builder

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        build-essential \
        ca-certificates \
        cpanminus \
        libsqlite3-dev && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /opt/taskpony
COPY cpanfile ./

RUN cpanm --notest --no-interactive -L /opt/taskpony/local --installdeps . && \
    cpanm --notest --no-interactive -L /opt/taskpony/local Starman

FROM perl:${PERL_VERSION}-slim-trixie AS runtime

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
        libsqlite3-0 && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /opt/taskpony

COPY --from=builder /opt/taskpony/local /opt/taskpony/local

COPY static/ static/
COPY taskpony.psgi taskpony.psgi
COPY README.md README.md

RUN mkdir -p /opt/taskpony/db && chown 1000:1000 /opt/taskpony/db

ENV PERL5LIB="/opt/taskpony/local/lib/perl5"
ENV PATH="/opt/taskpony/local/bin:${PATH}"

EXPOSE 5000

USER 1000

CMD ["plackup", "-p", "5000", "taskpony.psgi"]
