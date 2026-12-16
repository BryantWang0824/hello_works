#!/bin/bash
# Postgres's docker-entrypoint runs *.sql against $POSTGRES_DB (= demo),
# but DBM also inspects the default `postgres` + `template1` maintenance
# databases. Both pg_stat_statements AND the datadog.explain_statement
# function must exist in every database Datadog will touch.
set -e

for db in postgres template1; do
  psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "$db" <<-SQL
    CREATE EXTENSION IF NOT EXISTS pg_stat_statements;

    CREATE SCHEMA IF NOT EXISTS datadog;
    GRANT USAGE ON SCHEMA datadog TO datadog;
    GRANT USAGE ON SCHEMA public  TO datadog;

    CREATE OR REPLACE FUNCTION datadog.explain_statement(
        l_query     TEXT,
        OUT explain JSON
    ) RETURNS SETOF JSON AS
    \$\$
    DECLARE
      curs REFCURSOR;
      plan JSON;
    BEGIN
      OPEN curs FOR EXECUTE pg_catalog.concat('EXPLAIN (FORMAT JSON) ', l_query);
      FETCH curs INTO plan;
      CLOSE curs;
      RETURN QUERY SELECT plan;
    END;
    \$\$
    LANGUAGE 'plpgsql'
    RETURNS NULL ON NULL INPUT
    SECURITY DEFINER;

    GRANT EXECUTE ON FUNCTION datadog.explain_statement(TEXT) TO datadog;
SQL
done
