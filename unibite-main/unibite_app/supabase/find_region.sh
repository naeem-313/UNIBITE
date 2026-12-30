#!/usr/bin/env bash
REF="lfzuzruoklfzdfibgqaw"
: "${SUPABASE_DB_PASSWORD:?Set SUPABASE_DB_PASSWORD before running this helper}"
PW="$SUPABASE_DB_PASSWORD"
regions="us-east-1 us-east-2 us-west-1 us-west-2 eu-west-1 eu-west-2 eu-west-3 eu-central-1 eu-central-2 eu-north-1 ap-south-1 ap-southeast-1 ap-southeast-2 ap-northeast-1 ap-northeast-2 ca-central-1 sa-east-1"
for region in $regions; do
  for prefix in aws-0 aws-1; do
    host="$prefix-$region.pooler.supabase.com"
    out=$(supabase db push --db-url "postgresql://postgres.$REF:$PW@$host:5432/postgres" --dry-run 2>&1)
    if echo "$out" | grep -qi "not found"; then
      echo "no:  $host"
    else
      echo "YES: $host"
      echo "----"
      echo "$out" | tail -6
      exit 0
    fi
  done
done
echo "NO MATCH FOUND"
