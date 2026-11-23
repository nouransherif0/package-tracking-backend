# database dockerfile (same as containerfile)
FROM postgres:16-alpine

# default environment variables
ENV POSTGRES_DB=packagetracking
ENV POSTGRES_USER=postgres
ENV POSTGRES_PASSWORD=postgres


# copy init sql into entrypoint directory to run automatically on startup
COPY init.sql /docker-entrypoint-initdb.d/01_init.sql


# expose postgres port
EXPOSE 5432
