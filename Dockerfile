# Stage 1: Build Caddy
FROM caddy:2-alpine AS caddy-builder

# Stage 2: PHP-FPM runtime with Caddy
FROM php:8.1-fpm-alpine

# Install required PHP extensions and system dependencies
RUN apk add --no-cache \
        libpng-dev \
        libjpeg-turbo-dev \
        freetype-dev \
        libzip-dev \
        oniguruma-dev \
        icu-dev \
        curl \
    && docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install -j$(nproc) \
        gd \
        mysqli \
        pdo \
        pdo_mysql \
        zip \
        mbstring \
        intl \
        opcache

# Copy Caddy binary from the official image
COPY --from=caddy-builder /usr/bin/caddy /usr/bin/caddy

# Configure PHP-FPM to listen on 127.0.0.1:9000
RUN sed -i 's|listen = /var/run/php-fpm.sock|listen = 127.0.0.1:9000|g' /usr/local/etc/php-fpm.d/www.conf \
    && sed -i 's|;listen = 127.0.0.1:9000|listen = 127.0.0.1:9000|g' /usr/local/etc/php-fpm.d/www.conf

# Copy application files
COPY . /var/www/html

# Set correct ownership
RUN chown -R www-data:www-data /var/www/html

# Copy Caddyfile
COPY Caddyfile /etc/caddy/Caddyfile

# Expose port 80
EXPOSE 80

# Start PHP-FPM in the background, then run Caddy in the foreground
CMD php-fpm -D && caddy run --config /etc/caddy/Caddyfile --adapter caddyfile
