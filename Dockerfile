# https://hexdocs.pm/phoenix/installation.html
# https://hexdocs.pm/phoenix/up_and_running.html
# docker build -t wixir --pull .
# docker run -it --rm wixir:latest bash
FROM elixir:1.18.4

WORKDIR /

RUN apt-get update && \
    apt-get -y install --no-install-recommends \
      build-essential \
      ca-certificates \
      curl \
      git \
      nodejs \
      npm \
      unzip \
      vim \
      wget \
      zip && \
    mix local.hex --force && \
    mix archive.install hex phx_new 1.7.21 --force && \
    mix local.rebar --force && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app

CMD ["mix" , "phx.server"]
