FROM php:7.4-apache



# Set working directory
WORKDIR /var/www/html

# Copy application files
COPY . .

# Expose port
EXPOSE 80

CMD ["apache2-foreground"]
