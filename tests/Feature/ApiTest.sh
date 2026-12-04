# tests/Feature/ApiTest.sh

it "refuses the API without RACF credentials"
    get /api/users
    assert_status 401
    assert_see "ICH408I"

it "refuses the wrong RACF user"
    get /api/users GUEST
    assert_status 401

it "lists users as JSON for IBMUSER"
    get /api/users IBMUSER
    assert_status 200
    assert_header "Content-Type: application/json"
    assert_see '"name":"Grace Hopper"'

it "shows a single user as JSON"
    get /api/users/2 IBMUSER
    assert_status 200
    assert_see '"email":"jean@example.com"'
