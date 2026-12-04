      *> app/Http/Middleware/MAINFRAME-HEADERS.cbl
      *> An "after" middleware: decorates every response.
       IDENTIFICATION DIVISION.
       PROGRAM-ID. MAINFRAME-HEADERS.

       DATA DIVISION.
       LINKAGE SECTION.
       COPY REQUEST.
       COPY RESPONSE.
       COPY MW-CONTROL.

       PROCEDURE DIVISION USING REQUEST RESPONSE MW-CONTROL.
       MAIN-LINE.
           IF MW-AFTER
               CALL 'RESPONSE-HEADER' USING RESPONSE
                   BY CONTENT 'X-Powered-By: COBOL-85'
               CALL 'RESPONSE-HEADER' USING RESPONSE
                   BY CONTENT 'X-Batch-Window: OPEN'
               CALL 'RESPONSE-HEADER' USING RESPONSE
                   BY CONTENT 'X-Understanding: optional'
           END-IF
           GOBACK.
