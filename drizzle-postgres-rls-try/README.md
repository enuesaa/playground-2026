# drizzle with postgres rls

- drizzle が row level security に対応してたので試してみた

```bash
docker compose up -d
pnpm drizzle-kit generate
pnpm drizzle-kit migrate
```

こうなる
```bash
$ docker compose exec db psql -U postgres -c '\d pets'

                            Table "public.pets"
 Column |  Type   | Collation | Nullable |             Default
--------+---------+-----------+----------+----------------------------------
 id     | integer |           | not null | nextval('pets_id_seq'::regclass)
 owner  | text    |           | not null |
 name   | text    |           | not null |
Indexes:
    "pets_pkey" PRIMARY KEY, btree (id)
Policies:
    POLICY "own_pets"
      TO player
      USING ((owner = current_setting('app.user'::text, true)))
      WITH CHECK ((owner = current_setting('app.user'::text, true)))

$ pnpm tsx index.ts
taro:  Pochi, Koro, Mike
```

## Links
- https://orm.drizzle.team/docs/rls
