      *> cobtisan inspire
       IDENTIFICATION DIVISION.
       PROGRAM-ID. INSPIRE.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  WS-NOW                     PIC X(21).
       01  WS-SEED                    PIC 9(8).
       01  WS-PICK                    PIC 9(2).
       01  WS-QUOTES.
           05  FILLER PIC X(100) VALUE
               'There is no cloud. Just someone else''s mainframe.'.
           05  FILLER PIC X(100) VALUE
               'It is not legacy code. It is load-bearing code.'.
           05  FILLER PIC X(100) VALUE
               'Verbosity is the ultimate job security.'.
           05  FILLER PIC X(100) VALUE
               'Ship confidently. Understand optionally.'.
           05  FILLER PIC X(100) VALUE
               'Real programmers count columns, not lines.'.
           05  FILLER PIC X(100) VALUE
               'Every batch window is a fresh start.'.
       01  WS-QUOTE-TABLE REDEFINES WS-QUOTES.
           05  WS-QUOTE OCCURS 6 TIMES PIC X(100).

       PROCEDURE DIVISION.
       MAIN-LINE.
           MOVE FUNCTION CURRENT-DATE TO WS-NOW
           MOVE WS-NOW(9:8) TO WS-SEED
           COMPUTE WS-PICK =
               FUNCTION MOD(WS-SEED, 6) + 1
           DISPLAY ' '
           DISPLAY '  "' FUNCTION TRIM(WS-QUOTE(WS-PICK)) '"'
           DISPLAY ' '
           GOBACK.
