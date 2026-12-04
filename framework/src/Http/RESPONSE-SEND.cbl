      *> $response->send() - writes CGI headers and body to SYSOUT.
       IDENTIFICATION DIVISION.
       PROGRAM-ID. RESPONSE-SEND.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  WS-I                       PIC 9(2).
       01  WS-TEXT                    PIC X(40).

       LINKAGE SECTION.
       COPY RESPONSE.

       PROCEDURE DIVISION USING RESPONSE.
       MAIN-LINE.
           EVALUATE RES-STATUS
               WHEN 200 MOVE 'OK'                    TO WS-TEXT
               WHEN 201 MOVE 'Created'               TO WS-TEXT
               WHEN 302 MOVE 'Found'                 TO WS-TEXT
               WHEN 401 MOVE 'Unauthorized'          TO WS-TEXT
               WHEN 404 MOVE 'Not Found'             TO WS-TEXT
               WHEN 419 MOVE 'Page Expired'          TO WS-TEXT
               WHEN 422 MOVE 'Unprocessable Content' TO WS-TEXT
               WHEN OTHER
                   MOVE 'Internal Server Error'      TO WS-TEXT
           END-EVALUATE

           DISPLAY 'Status: ' RES-STATUS ' '
                   FUNCTION TRIM(WS-TEXT)
           DISPLAY 'Content-Type: '
                   FUNCTION TRIM(RES-CONTENT-TYPE)
           PERFORM VARYING WS-I FROM 1 BY 1
                   UNTIL WS-I > RES-HEADER-COUNT
               DISPLAY FUNCTION TRIM(RES-HEADER(WS-I) TRAILING)
           END-PERFORM
           DISPLAY X'0A' WITH NO ADVANCING

           IF RES-BODY-LEN > 0
               DISPLAY RES-BODY(1:RES-BODY-LEN) WITH NO ADVANCING
           END-IF
           GOBACK.
