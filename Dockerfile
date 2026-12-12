# syntax=docker/dockerfile:1

FROM ruby:4.0-slim AS build

ENV GEM_HOME=/opt/gems

# mini_racer needs a C++ compiler, the gemspec lists its files via git
# hadolint ignore=DL3008
RUN apt-get update \
  && apt-get install -y --no-install-recommends build-essential git \
  && rm -rf /var/lib/apt/lists/*

WORKDIR /src
COPY . .

RUN gem build proxy_pac_rb.gemspec --output /tmp/proxy_pac_rb.gem \
  && gem install --no-document /tmp/proxy_pac_rb.gem mini_racer:'~> 0.22' \
  # V8 is linked into the extension of mini_racer, its static library and the
  # build leftovers are not needed at runtime
  && rm -rf "$GEM_HOME"/cache "$GEM_HOME"/gems/libv8-node-*/vendor \
  && find "$GEM_HOME" -name '*.o' -delete


FROM ruby:4.0-slim

LABEL org.opencontainers.image.source="https://github.com/feduxorg/proxy_pac_rb" \
      org.opencontainers.image.description="Lint, compress and evaluate proxy auto-config files" \
      org.opencontainers.image.licenses="MIT"

ENV GEM_HOME=/opt/gems \
    PATH=/opt/gems/bin:$PATH

COPY --from=build /opt/gems /opt/gems

RUN useradd --create-home --uid 1000 pprb

# numeric, so that the host can check that it is not root
USER 1000
WORKDIR /work

ENTRYPOINT ["pprb"]
CMD ["help"]
