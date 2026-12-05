      *> env('KEY') - the process environment, which .env fills in
      *> the first time a key is missing from it, unless .env has
      *> been loaded already. A Cobtane worker inherits the master's
      *> load, so each worker sees the same .env until a reload.
       IDENTIFICATION DIVISION.
       PROGRAM-ID. ENV.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  WS-KEY                     PIC X(100).
       01  WS-VALUE                   PIC X(400).
       01  ENV-LOADED                 PIC X EXTERNAL.

       LINKAGE SECTION.
       01  LK-KEY                     PIC X ANY LENGTH.
       01  LK-VALUE                   PIC X ANY LENGTH.

       PROCEDURE DIVISION USING LK-KEY LK-VALUE.
       MAIN-LINE.
           MOVE LK-KEY TO WS-KEY
           PERFORM READ-PROCESS-ENV
           IF WS-VALUE = SPACES AND ENV-LOADED NOT = 'Y'
               CALL 'LOAD-ENVIRONMENT'
               PERFORM READ-PROCESS-ENV
           END-IF
           MOVE WS-VALUE TO LK-VALUE
           GOBACK.

       READ-PROCESS-ENV.
           MOVE SPACES TO WS-VALUE
           DISPLAY WS-KEY UPON ENVIRONMENT-NAME
           ACCEPT WS-VALUE FROM ENVIRONMENT-VALUE.
