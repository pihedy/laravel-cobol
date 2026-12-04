      *> app/Http/KERNEL.cbl - global middleware, in order.
       IDENTIFICATION DIVISION.
       PROGRAM-ID. APP-KERNEL.

       PROCEDURE DIVISION.
           CALL 'MIDDLEWARE-APPEND'
               USING BY CONTENT 'MAINFRAME-HEADERS'.
           CALL 'MIDDLEWARE-APPEND'
               USING BY CONTENT 'VERIFY-CSRF-TOKEN'.
           GOBACK.
