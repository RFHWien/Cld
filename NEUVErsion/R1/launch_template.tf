# R1: Webserver via Docker (NGINX)
docker run -d -p 80:80 \
${var.account_id}.dkr.ecr.${var.region}.amazonaws.com/startup-web:v1
