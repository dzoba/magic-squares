#!/bin/sh
# Run both checkers on every square. Needs python3 and PARI/GP (gp).
cd "$(dirname "$0")/squares" || exit 1
status=0
for f in *.txt; do
  kind=magic; case $f in semimagic-*) kind=semi;; esac
  k=$(echo "$f" | sed -E 's/.*-([0-9]+)th-powers\.txt/\1/')
  echo "$f"
  python3 ../check.py "$f" "$k" "$kind" | sed 's/^/  python /' || status=1
  SQ_FILE="$f" SQ_K="$k" SQ_KIND="$kind" gp -q -f -s 512M ../check.gp | sed 's/^/  pari   /' || status=1
done
exit $status
