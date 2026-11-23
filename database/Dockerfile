# database dockerfile
from postgres:16-alpine



# default env variables
env POSTGRES_DB=packagetracking
 env POSTGRES_USER=postgres
env POSTGRES_PASSWORD=postgres





# copy init sql into entrypoint
copy init.sql /docker-entrypoint-initdb.d/01_init.sql




expose 5432
