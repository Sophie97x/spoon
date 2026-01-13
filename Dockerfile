# Use nginx as base image for serving static files
FROM nginx:alpine

# Copy all HTML files
COPY *.html /usr/share/nginx/html/

# Copy asset directory with CSS and other files
COPY "The Travelling Spoon – The Travelling Spoon_files/" /usr/share/nginx/html/"The Travelling Spoon – The Travelling Spoon_files/"

# Expose port 80
EXPOSE 80

# Start nginx
CMD ["nginx", "-g", "daemon off;"]
