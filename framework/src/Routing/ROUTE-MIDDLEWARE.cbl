      *> ->middleware('auth') - applies to the route registered
      *> last. A fluent interface, if you squint.
       IDENTIFICATION DIVISION.
       PROGRAM-ID. ROUTE-MIDDLEWARE.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       COPY ROUTES.
       01  WS-N                       PIC 9(2).

       LINKAGE SECTION.
       01  LK-MIDDLEWARE              PIC X ANY LENGTH.

       PROCEDURE DIVISION USING LK-MIDDLEWARE.
       MAIN-LINE.
           IF RT-COUNT = 0 OR RT-MW-COUNT(RT-COUNT) >= 5
               GOBACK
           END-IF
           ADD 1 TO RT-MW-COUNT(RT-COUNT)
           MOVE RT-MW-COUNT(RT-COUNT) TO WS-N
           MOVE LK-MIDDLEWARE TO RT-MIDDLEWARE(RT-COUNT, WS-N)
           GOBACK.
