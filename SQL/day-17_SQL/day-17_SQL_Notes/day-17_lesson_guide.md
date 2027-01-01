# Day 17 lesson guide

## L1 - EXTRACT
Takes one part (a number) out of a date.
```sql
extract(year from date '2026-12-31')     -- 2026
extract(quarter from date '2026-12-31')  -- 4
extract(dow from date '2026-12-31')      -- 4 (Sunday is 0)
```

## L2 - DATE_TRUNC and TO_CHAR
DATE_TRUNC cuts a date back to the start of a period. TO_CHAR turns a date into text.
```sql
date_trunc('month', date '2026-12-31')::date   -- 2026-12-01
to_char(date '2026-12-31', 'DD-Mon-YYYY')      -- 31-Dec-2026
to_char(date '2026-12-31', 'FMDay')            -- Thursday
```

## L3 - Date arithmetic
```sql
date '2026-12-31' - date '2026-12-25'          -- 6 (days)
date '2026-12-31' - interval '1 month'         -- 2026-11-30 00:00:00
```

## L4 - Text functions
```sql
trim('  chair  ')                      -- chair (removes outer spaces)
initcap('office chair')               -- Office Chair
upper('chair')                        -- CHAIR
length('chair')                       -- 5
left('CA-2013-152156', 2)             -- CA
split_part('CA-2013-152156', '-', 2)  -- 2013
'Pune' || ', ' || 'India'             -- Pune, India
'Office Chair' ilike '%chair%'        -- true (ignores case)
```

## L5 - generate_series
Makes a list of numbers or dates, even when your table has no rows for them.
```sql
select generate_series(1, 5);         -- 1 2 3 4 5

select d::date
from generate_series(date '2026-01-01', date '2026-01-07',
                     interval '1 day') as d;
```
