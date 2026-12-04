      *> redirect('/somewhere')
       IDENTIFICATION DIVISION.
       PROGRAM-ID. RESPONSE-REDIRECT.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  WS-HEADER                  PIC X(200).

       LINKAGE SECTION.
       COPY RESPONSE.
       01  LK-URL                     PIC X ANY LENGTH.

       PROCEDURE DIVISION USING RESPONSE LK-URL.
       MAIN-LINE.
           MOVE 302 TO RES-STATUS
           MOVE 0 TO RES-BODY-LEN
           MOVE SPACES TO WS-HEADER
           STRING 'Location: '            DELIMITED BY SIZE
                  FUNCTION TRIM(LK-URL)   DELIMITED BY SIZE
                  INTO WS-HEADER
           END-STRING
           CALL 'RESPONSE-HEADER' USING RESPONSE WS-HEADER
           GOBACK.
