# Use nginx as base image for serving static files
FROM nginx:alpine

# Copy website files to nginx
COPY *.html /usr/share/nginx/html/
COPY product-*.html /usr/share/nginx/html/

# Copy any CSS, JS, or other assets if present
COPY */*.css /usr/share/nginx/html/ 2>/dev/null || true
COPY */*.js /usr/share/nginx/html/ 2>/dev/null || true

# Expose port 80
EXPOSE 80

# Start nginx
CMD ["nginx", "-g", "daemon off;"]
