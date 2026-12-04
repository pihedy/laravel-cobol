      *> view(...)->with('KEY', $value)
       IDENTIFICATION DIVISION.
       PROGRAM-ID. VIEW-SET.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  WS-KEY                     PIC X(30).
       01  WS-I                       PIC 9(2).

       LINKAGE SECTION.
       COPY VIEW-DATA.
       01  LK-KEY                     PIC X ANY LENGTH.
       01  LK-VALUE                   PIC X ANY LENGTH.

       PROCEDURE DIVISION USING VIEW-DATA LK-KEY LK-VALUE.
       MAIN-LINE.
           MOVE LK-KEY TO WS-KEY
           PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I > VD-COUNT
               IF VD-KEY(WS-I) = WS-KEY
                   MOVE LK-VALUE TO VD-VALUE(WS-I)
                   GOBACK
               END-IF
           END-PERFORM
           IF VD-COUNT < 20
               ADD 1 TO VD-COUNT
               MOVE WS-KEY TO VD-KEY(VD-COUNT)
               MOVE LK-VALUE TO VD-VALUE(VD-COUNT)
           END-IF
           GOBACK.
