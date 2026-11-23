# database dockerfile
FROM postgres:16-alpine



# default env variables
ENV POSTGRES_DB=packagetracking
 ENV POSTGRES_USER=postgres
ENV POSTGRES_PASSWORD=postgres





# copy init sql into entrypoint
COPY init.sql /docker-entrypoint-initdb.d/01_init.sql




EXPOSE 5432
