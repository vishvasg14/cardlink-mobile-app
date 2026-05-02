#!/bin/bash
# CardLink Backend API Test Suite
# Usage: ./test-api.sh [base_url]
# Default base_url: http://localhost:5000/api

BASE_URL="${1:-http://localhost:5000/api}"
AUTH_TOKEN=""
USER_ID=""
CARD_ID=""
TEST_EMAIL="test$(date +%s)@example.com"
PASS="password123"

C='\033[0;32m'   # green pass
R='\033[0;31m'   # red fail
Y='\033[1;33m'   # yellow info
N='\033[0m'      # reset

pass()  { echo -e "${C}[PASS]${N} $1"; }
fail()  { echo -e "${R}[FAIL]${N} $1"; }
info()  { echo -e "${Y}[INFO]${N} $1"; }

do_get() {
  /usr/bin/curl -s -X GET "$BASE_URL$1" \
    -H "Content-Type: application/json" \
    ${AUTH_TOKEN:+-H "Authorization: Bearer $AUTH_TOKEN"}
}

do_post() {
  /usr/bin/curl -s -X POST "$BASE_URL$1" \
    -H "Content-Type: application/json" \
    ${AUTH_TOKEN:+-H "Authorization: Bearer $AUTH_TOKEN"} \
    -d "$2"
}

do_put() {
  /usr/bin/curl -s -X PUT "$BASE_URL$1" \
    -H "Content-Type: application/json" \
    ${AUTH_TOKEN:+-H "Authorization: Bearer $AUTH_TOKEN"} \
    -d "$2"
}

do_patch() {
  /usr/bin/curl -s -X PATCH "$BASE_URL$1" \
    -H "Content-Type: application/json" \
    ${AUTH_TOKEN:+-H "Authorization: Bearer $AUTH_TOKEN"} \
    -d "$2"
}

do_delete() {
  /usr/bin/curl -s -X DELETE "$BASE_URL$1" \
    -H "Content-Type: application/json" \
    ${AUTH_TOKEN:+-H "Authorization: Bearer $AUTH_TOKEN"}
}

code_get() {
  /usr/bin/curl -s -o /dev/null -w "%{http_code}" -X GET "$BASE_URL$1" \
    -H "Content-Type: application/json" \
    ${AUTH_TOKEN:+-H "Authorization: Bearer $AUTH_TOKEN"}
}

code_post() {
  /usr/bin/curl -s -o /dev/null -w "%{http_code}" -X POST "$BASE_URL$1" \
    -H "Content-Type: application/json" \
    ${AUTH_TOKEN:+-H "Authorization: Bearer $AUTH_TOKEN"} \
    -d "$2"
}

code_put() {
  /usr/bin/curl -s -o /dev/null -w "%{http_code}" -X PUT "$BASE_URL$1" \
    -H "Content-Type: application/json" \
    ${AUTH_TOKEN:+-H "Authorization: Bearer $AUTH_TOKEN"} \
    -d "$2"
}

code_patch() {
  /usr/bin/curl -s -o /dev/null -w "%{http_code}" -X PATCH "$BASE_URL$1" \
    -H "Content-Type: application/json" \
    ${AUTH_TOKEN:+-H "Authorization: Bearer $AUTH_TOKEN"} \
    -d "$2"
}

code_delete() {
  /usr/bin/curl -s -o /dev/null -w "%{http_code}" -X DELETE "$BASE_URL$1" \
    -H "Content-Type: application/json" \
    ${AUTH_TOKEN:+-H "Authorization: Bearer $AUTH_TOKEN"}
}

extract_token() {
  python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('token',d.get('access_token','')))" 2>/dev/null || echo ""
}

extract_id() {
  python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('id',''))" 2>/dev/null || echo ""
}

echo "=========================================="
echo "  CardLink Backend API Test Suite"
echo "=========================================="
echo "Base URL: $BASE_URL"
echo "Test Email: $TEST_EMAIL"
echo ""

# ─── AUTH TESTS ───────────────────────────────────────────────────────────────

info "=== AUTH TESTS ==="

info "POST /auth/register"
DATA="{\"fullName\":\"Test User\",\"email\":\"$TEST_EMAIL\",\"password\":\"$PASS\"}"
RESP=$(do_post "/auth/register" "$DATA")
CODE=$(code_post "/auth/register" "$DATA")
AUTH_TOKEN=$(echo "$RESP" | extract_token)
if [ -n "$AUTH_TOKEN" ]; then
  pass "Register: OK (code $CODE)"
else
  fail "Register: no token (code $CODE)"
  echo "  Response: $RESP"
fi

info "POST /auth/register (duplicate - should fail)"
CODE=$(code_post "/auth/register" "$DATA")
if [ "$CODE" = "409" ] || [ "$CODE" = "400" ]; then
  pass "Register duplicate: correctly rejected (code $CODE)"
else
  fail "Register duplicate: expected 409/400, got $CODE"
fi

info "POST /auth/login"
DATA="{\"email\":\"$TEST_EMAIL\",\"password\":\"$PASS\"}"
RESP=$(do_post "/auth/login" "$DATA")
CODE=$(code_post "/auth/login" "$DATA")
NEW_TOKEN=$(echo "$RESP" | extract_token)
if [ -n "$NEW_TOKEN" ]; then
  pass "Login: OK (code $CODE)"
  AUTH_TOKEN="$NEW_TOKEN"
else
  fail "Login: no token (code $CODE)"
fi

info "POST /auth/login (wrong password - should fail)"
DATA="{\"email\":\"$TEST_EMAIL\",\"password\":\"wrongpass\"}"
CODE=$(code_post "/auth/login" "$DATA")
if [ "$CODE" = "401" ] || [ "$CODE" = "400" ]; then
  pass "Login wrong password: correctly rejected (code $CODE)"
else
  fail "Login wrong password: expected 401/400, got $CODE"
fi

info "POST /auth/login (wrong email - should fail)"
DATA="{\"email\":\"notexist@example.com\",\"password\":\"$PASS\"}"
CODE=$(code_post "/auth/login" "$DATA")
if [ "$CODE" = "401" ] || [ "$CODE" = "400" ]; then
  pass "Login wrong email: correctly rejected (code $CODE)"
else
  fail "Login wrong email: expected 401/400, got $CODE"
fi

info "GET /auth/me (authenticated)"
CODE=$(code_get "/auth/me")
if [ "$CODE" = "200" ]; then
  pass "GET /auth/me: OK (code $CODE)"
else
  fail "GET /auth/me: expected 200, got $CODE"
fi

info "GET /auth/me (unauthenticated - should fail)"
OLD_TOKEN="$AUTH_TOKEN"
unset AUTH_TOKEN
CODE=$(code_get "/auth/me")
AUTH_TOKEN="$OLD_TOKEN"
if [ "$CODE" = "403" ] || [ "$CODE" = "401" ]; then
  pass "GET /auth/me unauth: correctly rejected (code $CODE)"
else
  fail "GET /auth/me unauth: expected 403/401, got $CODE"
fi

# ─── CARDS TESTS ──────────────────────────────────────────────────────────────

echo ""
info "=== CARDS TESTS ==="

info "POST /cards"
DATA="{\"fullName\":\"John Doe\",\"email\":\"john@example.com\",\"phone\":\"+1234567890\",\"company\":\"Acme Corp\",\"jobTitle\":\"Engineer\"}"
RESP=$(do_post "/cards" "$DATA")
CODE=$(code_post "/cards" "$DATA")
CARD_ID=$(echo "$RESP" | extract_id)
if [ -n "$CARD_ID" ]; then
  pass "Create card: id=$CARD_ID (code $CODE)"
else
  fail "Create card: no id (code $CODE)"
  echo "  Response: $RESP"
fi

info "GET /cards"
CODE=$(code_get "/cards")
if [ "$CODE" = "200" ]; then
  pass "List cards: OK (code $CODE)"
else
  fail "List cards: expected 200, got $CODE"
fi

if [ -n "$CARD_ID" ]; then
  info "GET /cards/:id"
  CODE=$(code_get "/cards/$CARD_ID")
  if [ "$CODE" = "200" ]; then
    pass "Get card detail: OK (code $CODE)"
  else
    fail "Get card detail: expected 200, got $CODE"
  fi

  info "PUT /cards/:id"
  CODE=$(code_put "/cards/$CARD_ID" '{"jobTitle":"Senior Engineer"}')
  if [ "$CODE" = "200" ] || [ "$CODE" = "201" ]; then
    pass "Update card: OK (code $CODE)"
  else
    fail "Update card: expected 200/201, got $CODE"
  fi

  info "PATCH /cards/:id/public"
  CODE=$(code_patch "/cards/$CARD_ID/public" '{}')
  if [ "$CODE" = "200" ] || [ "$CODE" = "201" ]; then
    pass "Toggle public: OK (code $CODE)"
  else
    fail "Toggle public: expected 200/201, got $CODE"
  fi

  info "DELETE /cards/:id"
  CODE=$(code_delete "/cards/$CARD_ID")
  if [ "$CODE" = "200" ] || [ "$CODE" = "204" ]; then
    pass "Delete card: OK (code $CODE)"
  else
    fail "Delete card: expected 200/204, got $CODE"
  fi
fi

info "GET /cards/search?q=John"
CODE=$(code_get "/cards/search?q=John")
if [ "$CODE" = "200" ]; then
  pass "Search cards: OK (code $CODE)"
else
  fail "Search cards: expected 200, got $CODE"
fi

# ─── EVENTS TESTS ────────────────────────────────────────────────────────────

echo ""
info "=== EVENTS TESTS ==="

info "GET /events"
CODE=$(code_get "/events")
if [ "$CODE" = "200" ]; then
  pass "List events: OK (code $CODE)"
else
  fail "List events: expected 200, got $CODE"
fi

# ─── MY CARD TESTS ────────────────────────────────────────────────────────────

echo ""
info "=== MY CARD TESTS ==="

info "GET /my-card"
CODE=$(code_get "/my-card")
if [ "$CODE" = "200" ] || [ "$CODE" = "404" ]; then
  pass "Get my card: OK (code $CODE)"
else
  fail "Get my card: expected 200/404, got $CODE"
fi

info "PUT /my-card"
DATA="{\"fullName\":\"Test User\",\"email\":\"$TEST_EMAIL\"}"
CODE=$(code_put "/my-card" "$DATA")
if [ "$CODE" = "200" ] || [ "$CODE" = "201" ] || [ "$CODE" = "404" ]; then
  pass "Update my card: OK (code $CODE)"
else
  fail "Update my card: expected 200/201/404, got $CODE"
fi

# ─── CATEGORIES TESTS ────────────────────────────────────────────────────────

echo ""
info "=== CATEGORIES TESTS ==="

info "GET /categories"
CODE=$(code_get "/categories")
if [ "$CODE" = "200" ]; then
  pass "List categories: OK (code $CODE)"
else
  fail "List categories: expected 200, got $CODE"
fi

echo ""
info "=== Test Suite Complete ==="
info "Base URL: $BASE_URL"
