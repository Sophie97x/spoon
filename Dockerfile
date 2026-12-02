# Use nginx as base image for serving static files
FROM nginx:alpine

# Copy only the static site pages
COPY *.html /usr/share/nginx/html/

# Expose port 80
EXPOSE 80

# Start nginx
CMD ["nginx", "-g", "daemon off;"]
