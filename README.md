# pg_ddate

discordian dates (the most important date system) as a postgresql extension.

see also [my haskell library](https://github.com/hellerve/Data.DDate).

## features

- native `ddate` type for storing discordian dates
- automatic conversion between `date` and `ddate` types
- full comparison operators and b-tree indexing support
- Proper formatting with weekdays and holydays, including st tibb’s

## installation

honestly, i just use docker (there is a dockerfile), but if you must, you need
postgresql development headers installed. so on my machine (macos), for
instance, i need `brew install postgresql`.

then build and install the extension:

```bash
make
sudo make install
```

alternatively, install and try via docker.

## usage

create the extension in your database:

```sql
CREATE EXTENSION pg_ddate;
```

### basics

convert regular dates to discordian dates:

```sql
SELECT '2025-01-01'::date::ddate;
-- Result: Sweetmorn, Chaos 1, 3191 YOLD

SELECT '2025-03-19'::date::ddate;
-- Result: Prickle-Prickle, Discord 5, 3191 YOLD
```

convert discordian dates back to regular dates:

```sql
SELECT 'Chaos 1, 3191 YOLD'::ddate::date;
-- Result: 2025-01-01
```

current date:

```sql
SELECT ddate_now();
```

### comparison and ordering

the `ddate` type supports all standard comparison operators:

```sql
SELECT 'Chaos 1, 3191 YOLD'::ddate < 'Discord 1, 3191 YOLD'::ddate;
-- Result: true

-- will work as expected with ORDER BY
SELECT d FROM discordian_dates ORDER BY d;
```

## license

this extension is released under the postgresql license, though i really
couldn’t care less what you do with it.

<hr/>

hail eris.
