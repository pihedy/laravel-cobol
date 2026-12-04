      *> $request->input('name') - route params first, then
      *> query string and form fields.
      *>
      *>     CALL 'REQUEST-INPUT' USING REQUEST
      *>                                BY CONTENT 'name'
      *>                                BY REFERENCE WS-NAME
       IDENTIFICATION DIVISION.
       PROGRAM-ID. REQUEST-INPUT.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  WS-NAME                    PIC X(30).
       01  WS-I                       PIC 9(2).

       LINKAGE SECTION.
       COPY REQUEST.
       01  LK-NAME                    PIC X ANY LENGTH.
       01  LK-VALUE                   PIC X ANY LENGTH.

       PROCEDURE DIVISION USING REQUEST LK-NAME LK-VALUE.
       MAIN-LINE.
           MOVE LK-NAME TO WS-NAME
           MOVE SPACES TO LK-VALUE
           PERFORM VARYING WS-I FROM 1 BY 1
                   UNTIL WS-I > REQ-PARAM-COUNT
               IF REQ-PARAM-NAME(WS-I) = WS-NAME
                   MOVE REQ-PARAM-VALUE(WS-I) TO LK-VALUE
                   GOBACK
               END-IF
           END-PERFORM
           PERFORM VARYING WS-I FROM 1 BY 1
                   UNTIL WS-I > REQ-INPUT-COUNT
               IF REQ-INPUT-NAME(WS-I) = WS-NAME
                   MOVE REQ-INPUT-VALUE(WS-I) TO LK-VALUE
                   GOBACK
               END-IF
           END-PERFORM
           GOBACK.
