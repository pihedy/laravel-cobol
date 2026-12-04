      *> app/Http/Middleware/VERIFY-CSRF-TOKEN.cbl
      *> POSTs must carry _token. The API is exempt.
       IDENTIFICATION DIVISION.
       PROGRAM-ID. VERIFY-CSRF-TOKEN.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  WS-TOKEN                   PIC X(100).
       01  WS-APP-KEY                 PIC X(100).

       LINKAGE SECTION.
       COPY REQUEST.
       COPY RESPONSE.
       COPY MW-CONTROL.

       PROCEDURE DIVISION USING REQUEST RESPONSE MW-CONTROL.
       MAIN-LINE.
           IF MW-AFTER OR REQ-METHOD NOT = 'POST'
              OR REQ-PATH(1:5) = '/api/'
               GOBACK
           END-IF
           CALL 'REQUEST-INPUT' USING REQUEST
                                      BY CONTENT '_token'
                                      BY REFERENCE WS-TOKEN
           CALL 'ENV' USING BY CONTENT 'APP_KEY' BY REFERENCE WS-APP-KEY
           IF WS-TOKEN = SPACES OR WS-TOKEN NOT = WS-APP-KEY
               CALL 'ABEND' USING BY CONTENT '419'
                                  BY CONTENT 'CSRF token mismatch.'
                                  BY REFERENCE RESPONSE
               SET MW-HALT TO TRUE
           END-IF
           GOBACK.
