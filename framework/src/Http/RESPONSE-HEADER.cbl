      *> $response->header('X-Name', 'value'), as one string.
       IDENTIFICATION DIVISION.
       PROGRAM-ID. RESPONSE-HEADER.

       DATA DIVISION.
       LINKAGE SECTION.
       COPY RESPONSE.
       01  LK-HEADER                  PIC X ANY LENGTH.

       PROCEDURE DIVISION USING RESPONSE LK-HEADER.
       MAIN-LINE.
           IF RES-HEADER-COUNT < 10
               ADD 1 TO RES-HEADER-COUNT
               MOVE LK-HEADER TO RES-HEADER(RES-HEADER-COUNT)
           END-IF
           GOBACK.
