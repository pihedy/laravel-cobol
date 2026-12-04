      *> database/seeders/DATABASE-SEEDER.cbl
       IDENTIFICATION DIVISION.
       PROGRAM-ID. DATABASE-SEEDER.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       COPY USER-RECORD.
       01  MODEL-STATUS               PIC XX.

       PROCEDURE DIVISION.
       RUN-SEEDER.
           MOVE 'Grace Hopper' TO USER-NAME
           MOVE 'grace@example.com' TO USER-EMAIL
           PERFORM CREATE-USER

           MOVE 'Jean Sammet' TO USER-NAME
           MOVE 'jean@example.com' TO USER-EMAIL
           PERFORM CREATE-USER

           MOVE 'IBMUSER' TO USER-NAME
           MOVE 'ibmuser@example.com' TO USER-EMAIL
           PERFORM CREATE-USER

           MOVE 0 TO RETURN-CODE
           GOBACK.

       CREATE-USER.
           CALL 'USER-MODEL' USING BY CONTENT 'CREATE'
                                   BY REFERENCE MODEL-STATUS
                                   USER-RECORD
           IF MODEL-STATUS NOT = '00'
               DISPLAY '  SEED FAILED, VSAM STATUS ' MODEL-STATUS
               MOVE 12 TO RETURN-CODE
               GOBACK
           END-IF.
