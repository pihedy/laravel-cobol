      *> $middleware->append(...) - global middleware.
       IDENTIFICATION DIVISION.
       PROGRAM-ID. MIDDLEWARE-APPEND.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       COPY MIDDLEWARE.

       LINKAGE SECTION.
       01  LK-MIDDLEWARE              PIC X ANY LENGTH.

       PROCEDURE DIVISION USING LK-MIDDLEWARE.
       MAIN-LINE.
           IF MW-GLOBAL-COUNT < 10
               ADD 1 TO MW-GLOBAL-COUNT
               MOVE LK-MIDDLEWARE TO MW-GLOBAL(MW-GLOBAL-COUNT)
           END-IF
           GOBACK.
