# Use nginx as base image for serving static files
FROM nginx:alpine

# Copy all files including HTML and assets
COPY . /usr/share/nginx/html/

# Expose port 80
EXPOSE 80

# Start nginx
CMD ["nginx", "-g", "daemon off;"]
