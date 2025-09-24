MODULE_big = pg_ddate
OBJS = pg_ddate.o

EXTENSION = pg_ddate
DATA = pg_ddate--1.0.sql

PG_CONFIG = pg_config
PGXS := $(shell $(PG_CONFIG) --pgxs)
include $(PGXS)

# Docker testing targets
.PHONY: docker-build docker-test docker-clean

docker-build:
	docker build -t pg_ddate .

docker-test: docker-build
	docker run --rm -d --name pg_ddate_test -e POSTGRES_HOST_AUTH_METHOD=trust pg_ddate
	sleep 5
	docker cp test.sql pg_ddate_test:/tmp/test.sql
	docker exec pg_ddate_test psql -U postgres -v ON_ERROR_STOP=1 -f /tmp/test.sql
	docker stop pg_ddate_test

docker-clean:
	-docker stop pg_ddate_test 2>/dev/null || true
	-docker rm pg_ddate_test 2>/dev/null || true
	-docker rmi pg_ddate 2>/dev/null || true
