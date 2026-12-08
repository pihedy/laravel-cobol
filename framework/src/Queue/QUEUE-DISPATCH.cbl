      *> dispatch(new SendWelcomeMail($user)), the JES2 edition.
      *>
      *>   CALL 'QUEUE-DISPATCH' USING BY CONTENT 'SENDWELC'
      *>                               BY REFERENCE WS-PAYLOAD
      *>
      *> Writes a JCL job card into QUEUE_DIRECTORY (default
      *> storage/queue). Nothing runs until someone types
      *> ./cobtisan queue:work. Just like the real thing.
       IDENTIFICATION DIVISION.
       PROGRAM-ID. QUEUE-DISPATCH.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT JCL-FILE ASSIGN TO DYNAMIC WS-PATH
               ORGANIZATION IS LINE SEQUENTIAL
               FILE STATUS IS WS-FS.

       DATA DIVISION.
       FILE SECTION.
       FD  JCL-FILE.
      *> 80 columns, give or take a long e-mail address.
       01  JCL-LINE                   PIC X(200).

       WORKING-STORAGE SECTION.
       01  WS-FS                      PIC XX.
       01  WS-DIR                     PIC X(150).
       01  WS-PATH                    PIC X(200).
       01  WS-JOB                     PIC X(8).
       01  WS-NOW                     PIC X(21).
       01  WS-SEQ                     PIC 99.
       01  WS-FREE                    PIC X.

       LINKAGE SECTION.
       01  LK-JOB                     PIC X ANY LENGTH.
       01  LK-PAYLOAD                 PIC X ANY LENGTH.

       PROCEDURE DIVISION USING LK-JOB LK-PAYLOAD.
       MAIN-LINE.
      *>   Job names are 8 characters. Ask IBM, not us.
           MOVE LK-JOB TO WS-JOB
           MOVE SPACES TO WS-DIR
           CALL 'ENV' USING BY CONTENT 'QUEUE_DIRECTORY'
                            BY REFERENCE WS-DIR
           IF WS-DIR = SPACES
               MOVE 'storage/queue' TO WS-DIR
           END-IF
           CALL 'CBL_CREATE_DIR' USING WS-DIR
           MOVE FUNCTION CURRENT-DATE TO WS-NOW

           PERFORM FIND-FREE-NAME
           IF WS-FREE NOT = 'Y'
               GOBACK
           END-IF

           OPEN OUTPUT JCL-FILE
           IF WS-FS NOT = '00'
               GOBACK
           END-IF
           MOVE SPACES TO JCL-LINE
           STRING '//' WS-JOB DELIMITED BY SPACE
                  ' JOB (ACCT),''LARAVEL'',CLASS=A,MSGCLASS=X'
                  DELIMITED BY SIZE INTO JCL-LINE
           END-STRING
           WRITE JCL-LINE
           MOVE SPACES TO JCL-LINE
           STRING '//* QUEUED ' WS-NOW(1:4) '-' WS-NOW(5:2) '-'
                  WS-NOW(7:2) ' ' WS-NOW(9:2) ':' WS-NOW(11:2)
                  ':' WS-NOW(13:2) ' BY LARAVEL FOR COBOL'
                  DELIMITED BY SIZE INTO JCL-LINE
           END-STRING
           WRITE JCL-LINE
           MOVE SPACES TO JCL-LINE
           STRING '//STEP1    EXEC PGM=' DELIMITED BY SIZE
                  WS-JOB DELIMITED BY SPACE
                  INTO JCL-LINE
           END-STRING
           WRITE JCL-LINE
           MOVE '//SYSIN    DD *' TO JCL-LINE
           WRITE JCL-LINE
           MOVE LK-PAYLOAD TO JCL-LINE
           WRITE JCL-LINE
           MOVE '/*' TO JCL-LINE
           WRITE JCL-LINE
           CLOSE JCL-FILE
           GOBACK.

      *> <timestamp>-<seq>-<job>.jcl, so the queue sorts itself.
       FIND-FREE-NAME.
           MOVE 'N' TO WS-FREE
           PERFORM VARYING WS-SEQ FROM 1 BY 1
                   UNTIL WS-FREE = 'Y' OR WS-SEQ > 98
               MOVE SPACES TO WS-PATH
               STRING WS-DIR DELIMITED BY SPACE
                      '/' WS-NOW(1:16) '-' WS-SEQ '-'
                      DELIMITED BY SIZE
                      WS-JOB DELIMITED BY SPACE
                      '.jcl' DELIMITED BY SIZE
                      INTO WS-PATH
               END-STRING
               OPEN INPUT JCL-FILE
               IF WS-FS = '35'
                   MOVE 'Y' TO WS-FREE
               ELSE
                   CLOSE JCL-FILE
               END-IF
           END-PERFORM.
