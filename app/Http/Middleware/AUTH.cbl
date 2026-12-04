      *> app/Http/Middleware/AUTH.cbl
      *> RACF-compatible authentication: send X-RACF-User and be
      *> the user named in RACF_ALLOWED_USER. Security by
      *> uppercase.
       IDENTIFICATION DIVISION.
       PROGRAM-ID. AUTH.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  WS-ALLOWED                 PIC X(8).
       01  WS-JSON                    PIC X(300).

       LINKAGE SECTION.
       COPY REQUEST.
       COPY RESPONSE.
       COPY MW-CONTROL.

       PROCEDURE DIVISION USING REQUEST RESPONSE MW-CONTROL.
       MAIN-LINE.
           IF MW-AFTER
               GOBACK
           END-IF
           CALL 'ENV' USING BY CONTENT 'RACF_ALLOWED_USER'
                            BY REFERENCE WS-ALLOWED
           MOVE FUNCTION UPPER-CASE(WS-ALLOWED) TO WS-ALLOWED
           IF REQ-RACF-USER = SPACES
              OR REQ-RACF-USER NOT = WS-ALLOWED
               MOVE SPACES TO WS-JSON
               STRING '{"message":"ICH408I USER('
                      FUNCTION TRIM(REQ-RACF-USER)
                      ') GROUP(WEB) NAME(UNKNOWN) '
                      'LOGON/JOB INITIATION - ACCESS REVOKED"}'
                      DELIMITED BY SIZE INTO WS-JSON
               END-STRING
               CALL 'RESPONSE-JSON' USING RESPONSE WS-JSON
               MOVE 401 TO RES-STATUS
               SET MW-HALT TO TRUE
           END-IF
           GOBACK.
