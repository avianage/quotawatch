# Use stable Nginx Alpine image
FROM nginx:alpine

# Copy application files to Nginx web root
COPY html/ /usr/share/nginx/html/

# Copy entrypoint script and make it executable
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

# Expose port 80
EXPOSE 80

# Use the custom entrypoint script
ENTRYPOINT ["/bin/sh", "/entrypoint.sh"]
