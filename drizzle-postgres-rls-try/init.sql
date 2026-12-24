create role player nologin;

alter default privileges in schema public
  grant select, insert, update, delete on tables to player;

alter default privileges in schema public
  grant usage, select on sequences to player;
