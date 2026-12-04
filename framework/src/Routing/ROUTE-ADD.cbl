      *> Route::addRoute($method, $uri, [$controller, $action])
       IDENTIFICATION DIVISION.
       PROGRAM-ID. ROUTE-ADD.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       COPY ROUTES.

       LINKAGE SECTION.
       01  LK-METHOD                  PIC X ANY LENGTH.
       01  LK-URI                     PIC X ANY LENGTH.
       01  LK-CONTROLLER              PIC X ANY LENGTH.
       01  LK-ACTION                  PIC X ANY LENGTH.

       PROCEDURE DIVISION USING LK-METHOD LK-URI
                                LK-CONTROLLER LK-ACTION.
       MAIN-LINE.
           IF RT-COUNT >= 50
               DISPLAY 'ROUTE-ADD: ROUTE TABLE FULL. CALL SALES.'
                   UPON SYSERR
               GOBACK
           END-IF
           ADD 1 TO RT-COUNT
           MOVE LK-METHOD     TO RT-METHOD(RT-COUNT)
           MOVE LK-URI        TO RT-URI(RT-COUNT)
           MOVE LK-CONTROLLER TO RT-CONTROLLER(RT-COUNT)
           MOVE LK-ACTION     TO RT-ACTION(RT-COUNT)
           MOVE 0             TO RT-MW-COUNT(RT-COUNT)
           GOBACK.
