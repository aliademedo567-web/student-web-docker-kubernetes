# Use a lightweight Nginx image as the base image
FROM nginx:alpine

# Copy the website files into Nginx's default public directory
COPY index.html /usr/share/nginx/html/index.html
COPY style.css /usr/share/nginx/html/style.css
COPY script.js /usr/share/nginx/html/script.js

# Nginx listens on port 80 inside the container
EXPOSE 80

# Run Nginx in the foreground so the container stays alive
CMD ["nginx", "-g", "daemon off;"]
