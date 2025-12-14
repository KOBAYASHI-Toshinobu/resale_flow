FROM ruby:3.3.9-slim-bullseye

# Install dependencies
RUN apt-get update -qq && \
    apt-get install -y --no-install-recommends \
    build-essential \
    libpq-dev \
    libyaml-dev \
    nodejs \
    npm \
    git \
    curl && \
    rm -rf /var/lib/apt/lists/*

RUN apt-get update -qq && \
    apt-get install --no-install-recommends -y \
    chromium \
    chromium-driver \
    fonts-liberation \
    # Japanese fonts for proper rendering in system tests
    fonts-noto-cjk \
    fonts-ipafont \
    # Additional dependencies for headless Chrome
    libnss3 \
    libgconf-2-4 \
    libxss1 \
    libasound2 \
    libatk-bridge2.0-0 \
    libgtk-3-0 \
    libgbm1 \
    tmux \
    && rm -rf /var/lib/apt/lists/*

# # Install Overmind
# RUN curl -fsSL -o /usr/local/bin/overmind https://github.com/DarthSim/overmind/releases/download/v2.5.1/overmind-v2.5.1-linux-amd64.gz && \
#     chmod +x /usr/local/bin/overmind

# Node.js 22のインストール
RUN curl -fsSL https://deb.nodesource.com/setup_22.x | bash - && \
    apt-get install -y nodejs && \
    rm -rf /var/lib/apt/lists/*

# Yarnのインストール
RUN npm install -g yarn

# Set working directory
WORKDIR /app

# Copy Gemfile and install gems
COPY Gemfile Gemfile.lock ./
RUN bundle install

# Copy application code
COPY . .

# Expose port
EXPOSE 3000

# Start Rails server
CMD ["rails", "server", "-b", "0.0.0.0"]
