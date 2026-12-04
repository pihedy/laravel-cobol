      *> database/migrations/CREATE-USERS-TABLE.cbl
      *>
      *> Schema::create('users', ...) - allocates a VSAM-style
      *> indexed file. Columns are declared in USER-RECORD.cpy,
      *> because the schema is the copybook and the copybook is
      *> the schema.
       IDENTIFICATION DIVISION.
       PROGRAM-ID. CREATE-USERS-TABLE.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT USERS-FILE ASSIGN TO DYNAMIC WS-PATH
               ORGANIZATION IS INDEXED
               ACCESS MODE IS DYNAMIC
               RECORD KEY IS UF-ID
               FILE STATUS IS WS-FS.

       DATA DIVISION.
       FILE SECTION.
       FD  USERS-FILE.
       01  USERS-FILE-REC.
           05  UF-ID                  PIC 9(9).
           05  FILLER                 PIC X(206).

       WORKING-STORAGE SECTION.
       01  WS-FS                      PIC XX.
       01  WS-PATH                    PIC X(200).
       01  WS-DB-DIR                  PIC X(150).

       PROCEDURE DIVISION.
       MIGRATE-UP.
           CALL 'ENV' USING BY CONTENT 'DB_DATABASE'
                            BY REFERENCE WS-DB-DIR
           IF WS-DB-DIR = SPACES
               MOVE 'database/data' TO WS-DB-DIR
           END-IF
           MOVE SPACES TO WS-PATH
           STRING WS-DB-DIR DELIMITED BY SPACE
                  '/USERS.dat' DELIMITED BY SIZE
                  INTO WS-PATH
           END-STRING
           OPEN OUTPUT USERS-FILE
           IF WS-FS NOT = '00'
               DISPLAY '  IDC3009I DEFINE CLUSTER FAILED, STATUS '
                       WS-FS
               MOVE 12 TO RETURN-CODE
               GOBACK
           END-IF
           CLOSE USERS-FILE
           MOVE 0 TO RETURN-CODE
           GOBACK.
