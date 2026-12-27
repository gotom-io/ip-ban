# ip-ban

IP addresses and blocks that goTom's nginx answers with 403.

- `ban.list`: the list, one address or block per line, e.g. `198.51.100.7 1;` or `198.51.100.0/24 1;`.
  Every nginx fetches it every 2 minutes. Never add `0.0.0.0/0` or a `default` line: that locks everyone out.
- `banned.conf`: used by goTom images before v14.2.0. Until no environment runs them anymore, add a ban
  there too, in the form of the existing entries. Remove the file afterwards.

Whoever can write to this repository decides who is banned, so keep write access to as few accounts as possible.

This repository is public.
