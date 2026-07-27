# Menggunakan web server Nginx yang ringan sebagai base image
FROM nginx:alpine

# Menyalin seluruh file website kita ke folder default Nginx di dalam container
COPY index.html /usr/share/nginx/html/
COPY style.css /usr/share/nginx/html/

# Expose port 80 untuk lalu lintas HTTP
EXPOSE 80
