      *> Illuminate\Foundation\Http\Kernel - boots the app,
      *> registers routes, dispatches, and writes a SYSOUT line.
       IDENTIFICATION DIVISION.
       PROGRAM-ID. HTTP-KERNEL.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT OPTIONAL SYSOUT-FILE
               ASSIGN TO 'storage/logs/SYSOUT.log'
               ORGANIZATION IS LINE SEQUENTIAL
               FILE STATUS IS WS-FS.

       DATA DIVISION.
       FILE SECTION.
       FD  SYSOUT-FILE.
       01  SYSOUT-LINE                PIC X(250).

       WORKING-STORAGE SECTION.
       COPY ROUTES.
       COPY MIDDLEWARE.
       01  WS-FS                      PIC XX.
       01  WS-NOW                     PIC X(21).

       LINKAGE SECTION.
       COPY REQUEST.
       COPY RESPONSE.

       PROCEDURE DIVISION USING REQUEST RESPONSE.
       MAIN-LINE.
           INITIALIZE RESPONSE
           MOVE 200 TO RES-STATUS
           MOVE 'text/html; charset=utf-8' TO RES-CONTENT-TYPE

           INITIALIZE ROUTE-TABLE
           INITIALIZE MIDDLEWARE-STACK

           CALL 'APP-KERNEL'
           CALL 'WEB-ROUTES'
           CALL 'API-ROUTES'

           CALL 'ROUTER' USING REQUEST RESPONSE

           PERFORM WRITE-SYSOUT
           GOBACK.

       WRITE-SYSOUT.
           MOVE FUNCTION CURRENT-DATE TO WS-NOW
           OPEN EXTEND SYSOUT-FILE
           IF WS-FS NOT = '00' AND WS-FS NOT = '05'
               EXIT PARAGRAPH
           END-IF
           MOVE SPACES TO SYSOUT-LINE
           STRING 'IEF403I LARAVEL '          DELIMITED BY SIZE
                  WS-NOW(1:4) '-' WS-NOW(5:2) '-' WS-NOW(7:2)
                                              DELIMITED BY SIZE
                  ' ' WS-NOW(9:2) ':' WS-NOW(11:2) ':'
                  WS-NOW(13:2)                DELIMITED BY SIZE
                  ' ' FUNCTION TRIM(REQ-METHOD)
                                              DELIMITED BY SIZE
                  ' ' FUNCTION TRIM(REQ-PATH) DELIMITED BY SIZE
                  ' RC=' RES-STATUS           DELIMITED BY SIZE
                  INTO SYSOUT-LINE
           END-STRING
           WRITE SYSOUT-LINE
           CLOSE SYSOUT-FILE.
