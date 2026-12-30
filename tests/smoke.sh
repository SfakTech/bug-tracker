#!/usr/bin/env bash
# Usage: tests/smoke.sh http://bug-tracker.ddev.site   (needs a freshly imported local database)
set -euo pipefail
base=$1; tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT

# req <user> <path> [curl args]: prints the page body, then the status code on the last line
req() { local u=$1 p=$2; shift 2; curl -sk -b "$tmp/$u" -c "$tmp/$u" -w '\n%{http_code}' "$@" "$base$p"; }
token() { req "$1" "$2" | grep -o 'name="_csrf" value="[^"]*"' | head -1 | cut -d'"' -f4; }
post() { local u=$1 p=$2 t; t=$(token "$u" "${from:-/tickets/create}"); shift 2; req "$u" "$p" -d "_csrf=$t" "$@"; }
check() { if grep -q -- "$2" <<<"$3"; then echo "ok   $1"; else echo "FAIL $1"; exit 1; fi; }

from=/login post admin /login -d email=admin@sfaktech.com -d password=admin123 >/dev/null
from=/login post user /login -d email=user@sfaktech.com -d password=user123 >/dev/null

post admin /tickets -d title=AdminTicket -d status=open -d priority=critical >/dev/null
post user /tickets -d title=UserTicket -d status=open -d priority=high >/dev/null
a=$(req admin /tickets | grep -o '/tickets/[0-9]*"[^>]*>AdminTicket' | head -1 | grep -o '[0-9]*' | head -1)
u=$(req user /tickets | grep -o '/tickets/[0-9]*"[^>]*>UserTicket' | head -1 | grep -o '[0-9]*' | head -1)

check "priority is saved" 'priority-critical' "$(req admin "/tickets/$a")"
check "owner can comment" '^302$' "$(post user "/tickets/$u/comments" -d body=hello)"
check "comment is shown" 'hello' "$(req user "/tickets/$u")"
check "other user cannot view" '^404$' "$(req user "/tickets/$a")"
check "other user cannot comment" '^404$' "$(post user "/tickets/$a/comments" -d body=x)"
check "other user cannot change status" '^404$' "$(post user "/tickets/$a/status" -d status=closed)"
check "other user cannot take ticket" '^404$' "$(post user "/tickets/$a/assign")"
check "admin can assign" '^302$' "$(post admin "/tickets/$a/assign" -d user_id=2)"
check "assignee can view" '^200$' "$(req user "/tickets/$a")"
check "assigned ticket is on the board" 'AdminTicket' "$(req user /board)"
check "css is served" 'auth-page' "$(req user /assets/css/style.css)"
