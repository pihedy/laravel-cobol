      *> env('KEY') - the process environment wins, then .env.
       IDENTIFICATION DIVISION.
       PROGRAM-ID. ENV.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT OPTIONAL ENV-FILE ASSIGN TO '.env'
               ORGANIZATION IS LINE SEQUENTIAL
               FILE STATUS IS WS-FS.

       DATA DIVISION.
       FILE SECTION.
       FD  ENV-FILE.
       01  ENV-LINE                   PIC X(500).

       WORKING-STORAGE SECTION.
       01  WS-FS                      PIC XX.
       01  WS-EOF                     PIC X.
       01  WS-KEY                     PIC X(100).
       01  WS-VALUE                   PIC X(400).
       01  WS-LINE-KEY                PIC X(100).
       01  WS-EQ                      PIC 9(3).
       01  WS-LEN                     PIC 9(3).

       LINKAGE SECTION.
       01  LK-KEY                     PIC X ANY LENGTH.
       01  LK-VALUE                   PIC X ANY LENGTH.

       PROCEDURE DIVISION USING LK-KEY LK-VALUE.
       MAIN-LINE.
           MOVE LK-KEY TO WS-KEY
           MOVE SPACES TO WS-VALUE
           DISPLAY WS-KEY UPON ENVIRONMENT-NAME
           ACCEPT WS-VALUE FROM ENVIRONMENT-VALUE
           IF WS-VALUE = SPACES
               PERFORM READ-DOTENV
           END-IF
           MOVE WS-VALUE TO LK-VALUE
           GOBACK.

       READ-DOTENV.
           OPEN INPUT ENV-FILE
           IF WS-FS NOT = '00'
               EXIT PARAGRAPH
           END-IF
           MOVE 'N' TO WS-EOF
           PERFORM UNTIL WS-EOF = 'Y'
               READ ENV-FILE
                   AT END MOVE 'Y' TO WS-EOF
                   NOT AT END PERFORM PARSE-LINE
               END-READ
           END-PERFORM
           CLOSE ENV-FILE.

       PARSE-LINE.
           IF ENV-LINE(1:1) = '#' OR ENV-LINE = SPACES
               EXIT PARAGRAPH
           END-IF
           MOVE 0 TO WS-EQ
           INSPECT ENV-LINE TALLYING WS-EQ
               FOR CHARACTERS BEFORE INITIAL '='
           IF WS-EQ = 0 OR WS-EQ >= 100
               EXIT PARAGRAPH
           END-IF
           MOVE ENV-LINE(1:WS-EQ) TO WS-LINE-KEY
           IF WS-LINE-KEY NOT = WS-KEY
               EXIT PARAGRAPH
           END-IF
           MOVE ENV-LINE(WS-EQ + 2:) TO WS-VALUE
      *>   Strip "quotes", like a real framework.
           IF WS-VALUE(1:1) = '"'
               MOVE ENV-LINE(WS-EQ + 3:) TO WS-VALUE
               MOVE FUNCTION LENGTH(FUNCTION TRIM(WS-VALUE TRAILING))
                   TO WS-LEN
               IF WS-VALUE(WS-LEN:1) = '"'
                   MOVE SPACE TO WS-VALUE(WS-LEN:1)
               END-IF
           END-IF.
