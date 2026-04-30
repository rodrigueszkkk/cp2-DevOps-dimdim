# 1. Criação da Rede
docker network create dimdim-network

# 2. Criação do Volume 
docker volume create mysql-dimdim-data

# 3. Execução do Container do Banco de Dados
docker run --name mysql-dimdim-RMXXXXX -d \
  -e MYSQL_ROOT_PASSWORD=senha-dimdim \
  -e MYSQL_DATABASE=db-dimdim \
  -e MYSQL_USER=user-dimdim \
  -e MYSQL_PASSWORD=senha-dimdim \
  --network dimdim-network \
  -p 3306:3306 \
  -v mysql-dimdim-data:/var/lib/mysql \
  -v ${PWD}/docker-entrypoint-initdb.d/init.sql:/docker-entrypoint-initdb.d/init.sql \
  mysql:8.0

# 4. Execução do Container da API
docker run --name api-dimdim-RMXXXXX -d \
  -v ${PWD}:/app \
  -w /app \
  -p 8080:8080 \
  --network dimdim-network \
  -e SPRING_DATASOURCE_URL=jdbc:mysql://mysql-dimdim-RMXXXXX:3306/db-dimdim \
  -e SPRING_DATASOURCE_USERNAME=user-dimdim \
  -e SPRING_DATASOURCE_PASSWORD=senha-dimdim \
  maven:3.9-eclipse-temurin-17 \
  bash -c "mvn clean package -DskipTests && java -jar target/*.jar"