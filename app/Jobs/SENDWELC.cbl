      *> app/Jobs/SENDWELC.cbl - SendWelcomeMail, as a batch job.
      *>
      *> Job names are limited to 8 characters, so
      *> SendWelcomeMail became SENDWELC. Nobody objected.
      *>
      *> Dispatched by USER-CONTROLLER on POST /users, run by
      *> ./cobtisan queue:work. The payload arrives in SYSIN:
      *>   USER-ID=4;EMAIL=ada@example.com
       IDENTIFICATION DIVISION.
       PROGRAM-ID. SENDWELC.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  WS-SYSIN                   PIC X(400).
       01  WS-SKIP                    PIC X(10).
       01  WS-USER-ID                 PIC X(9).
       01  WS-EMAIL                   PIC X(120).

       PROCEDURE DIVISION.
       MAIN-LINE.
           ACCEPT WS-SYSIN FROM ENVIRONMENT 'SYSIN'
           UNSTRING WS-SYSIN DELIMITED BY 'USER-ID=' OR ';EMAIL='
               INTO WS-SKIP WS-USER-ID WS-EMAIL
           END-UNSTRING

           IF WS-EMAIL = SPACES
               DISPLAY 'SENDWELC: NO EMAIL IN SYSIN. NOTHING SENT.'
               MOVE 12 TO RETURN-CODE
               GOBACK
           END-IF

           DISPLAY 'TO:      ' FUNCTION TRIM(WS-EMAIL)
           DISPLAY 'SUBJECT: WELCOME TO THE MAINFRAME'
           DISPLAY 'BODY:    YOUR ACCOUNT (USER-ID '
                   FUNCTION TRIM(WS-USER-ID) ') IS READY.'
           DISPLAY '         PLEASE ALLOW 3-5 BATCH WINDOWS.'
           DISPLAY 'STATUS:  SPOOLED. DELIVERY BY CARRIER PIGEON.'
           MOVE 0 TO RETURN-CODE
           GOBACK.
