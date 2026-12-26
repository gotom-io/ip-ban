# ip-ban

IP addresses and blocks that goTom's nginx answers with 403.

- `ban.list`: the list. nginx only accepts it with a valid signature in `ban.list.sig`, so change it with `./ban.sh`:
  `./ban.sh add 198.51.100.0/24`, `./ban.sh remove 198.51.100.0/24`.
- `banned.conf`: used by goTom images before v14.2.0. Remove it once no environment runs them anymore.

This repository is public.
