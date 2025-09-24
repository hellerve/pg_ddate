FROM postgres:16

RUN apt-get update && apt-get install -y \
    build-essential \
    postgresql-server-dev-16 \
    && rm -rf /var/lib/apt/lists/*

COPY . /tmp/pg_ddate/

WORKDIR /tmp/pg_ddate
RUN make clean && make && make install

RUN apt-get remove -y build-essential postgresql-server-dev-16 \
    && apt-get autoremove -y \
    && rm -rf /tmp/pg_ddate

USER postgres
