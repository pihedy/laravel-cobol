# tests/Feature/WorkerTest.sh - runs after WebTest, so user IDs stay put.

it "dispatches SENDWELC to the queue on POST /users"
    rm -rf "$QUEUE_DIRECTORY"
    post /users "_token=$(dotenv APP_KEY)&name=Margaret+Hamilton&email=margaret%40example.com"
    assert_status 302
    assert_queued SENDWELC

it "submits queued jobs to JES2 with queue:work"
    cobtisan queue:work
    assert_see "\$HASP373 SENDWELC STARTED"
    assert_see "TO:      margaret@example.com"
    assert_see "COND CODE 0000"
    assert_queue_empty

it "abends with S806 when the job program does not exist"
    printf '%s\n' "//NOSUCHPG JOB (ACCT),'LARAVEL',CLASS=A" \
        "//STEP1    EXEC PGM=NOSUCHPG" > "$QUEUE_DIRECTORY/0-NOSUCHPG.jcl"
    cobtisan queue:work
    assert_see "ABEND=S806"
    assert_queue_empty
    [ -f "$QUEUE_DIRECTORY/held/0-NOSUCHPG.jcl" ] || _fail "Expected the job in the HELD queue."

it "says when the queue is empty"
    cobtisan queue:work
    assert_see "No jobs on the queue"
