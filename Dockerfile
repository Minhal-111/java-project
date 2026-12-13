# Use lightweight Java runtime
FROM eclipse-temurin:17-jdk

WORKDIR /app

# Copy compiled files
COPY HelloServer.java .

# Compile inside container
RUN javac HelloServer.java

# Expose application port
EXPOSE 8080

# Run the server
CMD ["java", "HelloServer"]