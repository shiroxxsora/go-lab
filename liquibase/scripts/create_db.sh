#!/bin/sh

psql -U postgres -d postgres -h localhost -p 5432 -f create_db.sql

psql -U postgres -d golab -h localhost -p 5432 -f create_extensions.sql
