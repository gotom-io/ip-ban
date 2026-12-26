#!/bin/bash

# Changes, signs and publishes ban.list. nginx picks it up within about 7 minutes.
#
#   ./ban.sh add 198.51.100.0/24
#   ./ban.sh remove 198.51.100.0/24
#   ./ban.sh sign                     only sign and publish

set -e
cd "$(dirname "$0")"

# has to be in docker/lb-nginx/allowed_signers of the goTom repository and a signing key on GitHub
KEY="${BAN_KEY:-$HOME/.ssh/gotom_jumphost}"

[[ "$2" =~ /[0-7]$ ]] && { echo "Block too big: $2"; exit 1; }

git pull --quiet --ff-only
case "$1 ${2:+x}" in
  "add x") echo "$2 1;" >> ban.list ;;
  "remove x") sed -i "\#^${2//./\\.} 1;#d" ban.list ;;
  "sign ") ;;
  *) sed -n '3,7p' "$0"; exit 1 ;;
esac

echo "Touch the Yubikey twice: for the list and for the commit"
rm -f ban.list.sig
ssh-keygen -Y sign -f "$KEY" -n ip-ban ban.list
git add ban.list ban.list.sig
git -c gpg.format=ssh -c user.signingkey="$KEY" commit --quiet -S -m "$1${2:+ $2}"
git push --quiet
echo "Published"
