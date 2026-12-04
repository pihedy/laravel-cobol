      *> Route::get('/uri', [Controller::class, 'action'])
       IDENTIFICATION DIVISION.
       PROGRAM-ID. ROUTE-GET.

       DATA DIVISION.
       LINKAGE SECTION.
       01  LK-URI                     PIC X ANY LENGTH.
       01  LK-CONTROLLER              PIC X ANY LENGTH.
       01  LK-ACTION                  PIC X ANY LENGTH.

       PROCEDURE DIVISION USING LK-URI LK-CONTROLLER LK-ACTION.
       MAIN-LINE.
           CALL 'ROUTE-ADD' USING BY CONTENT 'GET'
                                  BY REFERENCE LK-URI
                                  LK-CONTROLLER LK-ACTION
           GOBACK.
