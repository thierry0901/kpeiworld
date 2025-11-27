# Gunakan base image JDK 17
FROM eclipse-temurin:17-jre-alpine

# Set working directory
WORKDIR /app

# Copy file JAR ke dalam image
COPY *.jar /app/app.jar

# Expose port jika aplikasi menggunakan port tertentu (misal 8080)
EXPOSE 80

# Command untuk menjalankan aplikasi
ENTRYPOINT ["java", "-jar", "/app/app.jar","--server.port=80"]

