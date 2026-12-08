# tests/TestCase.sh - a tiny Pest, in uppercase.
#
# Requests run straight through build/index with a CGI
# environment, so the tests need no web server.

PASSED=0
FAILED=0
T0=$(date +%s%N)
RESPONSE_STATUS=""
RESPONSE_HEADERS=""
RESPONSE_BODY=""
CURRENT_TEST=""
CURRENT_OK=1

_request() {  # _request METHOD URI [BODY] [RACF-USER]
    local method="$1" uri="$2" body="${3:-}" racf="${4:-}" raw
    raw="$(printf '%s' "$body" | \
        REQUEST_METHOD="$method" REQUEST_URI="$uri" \
        CONTENT_LENGTH="${#body}" HTTP_X_RACF_USER="$racf" \
        ./build/index)"
    RESPONSE_HEADERS="$(printf '%s\n' "$raw" | sed '/^$/q')"
    RESPONSE_BODY="$(printf '%s\n' "$raw" | sed '1,/^$/d')"
    RESPONSE_STATUS="$(printf '%s\n' "$RESPONSE_HEADERS" | sed -n 's/^Status: \([0-9]*\).*/\1/p')"
}

cobtisan() {  # cobtisan queue:work -> the output lands in RESPONSE_BODY
    RESPONSE_BODY="$(bash ./cobtisan "$@" 2>&1 | sed 's/\x1b\[[0-9;]*m//g')"
}

get()  { _request GET "$1" "" "${2:-}"; }
post() { _request POST "$1" "$2"; }

it() {
    _finish_test
    CURRENT_TEST="$1"
    CURRENT_OK=1
}

_fail() {
    if [ $CURRENT_OK -eq 1 ]; then
        CURRENT_OK=0
        printf "  ${R}✗${N} %s\n" "$(printf '%s' "$CURRENT_TEST" | tr a-z A-Z)"
    fi
    printf "      ${R}%s${N}\n" "$1"
}

_finish_test() {
    [ -z "$CURRENT_TEST" ] && return 0
    if [ $CURRENT_OK -eq 1 ]; then
        PASSED=$((PASSED + 1))
        printf "  ${G}✓${N} %s\n" "$(printf '%s' "$CURRENT_TEST" | tr a-z A-Z)"
    else
        FAILED=$((FAILED + 1))
    fi
    CURRENT_TEST=""
}

assert_status() {
    [ "$RESPONSE_STATUS" = "$1" ] || _fail "Expected status $1, got ${RESPONSE_STATUS:-nothing}."
}

assert_see() {
    printf '%s' "$RESPONSE_BODY" | grep -qF -- "$1" || _fail "Expected to see [$1]."
}

assert_dont_see() {
    printf '%s' "$RESPONSE_BODY" | grep -qF -- "$1" && _fail "Did not expect to see [$1]." || true
}

assert_header() {
    printf '%s' "$RESPONSE_HEADERS" | grep -qF -- "$1" || _fail "Expected header [$1]."
}

assert_queued() {  # assert_queued JOBNAME
    grep -qs "^//$1 JOB" "$QUEUE_DIRECTORY"/*.jcl || _fail "Expected job [$1] on the queue."
}

assert_queue_empty() {
    ls "$QUEUE_DIRECTORY"/*.jcl >/dev/null 2>&1 && _fail "Expected the queue to be empty." || true
}

test_summary() {
    _finish_test
    local ms=$(( ($(date +%s%N) - T0) / 1000000 ))
    echo
    if [ $FAILED -gt 0 ]; then
        printf "  ${B}Tests:${N}    ${R}%d failed${N}, ${G}%d passed${N}\n" "$FAILED" "$PASSED"
    else
        printf "  ${B}Tests:${N}    ${G}%d passed${N}\n" "$PASSED"
    fi
    printf "  ${B}Duration:${N} %sms (well within the batch window)\n\n" "$ms"
    [ $FAILED -eq 0 ]
}
