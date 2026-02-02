# --- Stage 1: Build Assets ---
FROM ruby:3.1-slim AS builder

# Install system dependencies
RUN apt-get update -qq && apt-get install -y \
    build-essential \
    libpq-dev \
    nodejs \
    npm \
    git \
    python3 \
    && rm -rf /var/lib/apt/lists/*

RUN npm install -g yarn

WORKDIR /app

# Install Ruby gems
COPY Gemfile Gemfile.lock ./
RUN bundle config set --local deployment 'true' \
    && bundle config set --local without 'development test' \
    && bundle install --jobs 4 --retry 3

# Install JS dependencies
COPY package.json yarn.lock ./
RUN yarn install --frozen-lockfile

# Copy application code
COPY . .

# Precompile assets
ENV RAILS_ENV=production
ENV SECRET_KEY_BASE=dummy_base_for_precompile
RUN bundle exec rake canvas:compile_assets

# --- Stage 2: Final Image ---
FROM ruby:3.1-slim

RUN apt-get update -qq && apt-get install -y \
    libpq5 \
    imagemagick \
    curl \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Copy from builder
COPY --from=builder /usr/local/bundle /usr/local/bundle
COPY --from=builder /app /app

# Add a non-root user for security
RUN groupadd -g 1001 canvas && \
    useradd -u 1001 -g canvas -m -s /bin/bash canvas && \
    chown -R canvas:canvas /app
USER canvas

ENV RAILS_ENV=production
ENV PORT=3000

EXPOSE 3000

CMD ["bundle", "exec", "puma", "-C", "config/puma.rb"]
