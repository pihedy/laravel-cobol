      *> public/INDEX.cbl - the front controller.
      *>
      *> Laravel:  $app->handleRequest(Request::capture());
      *> Us:       the following.
       IDENTIFICATION DIVISION.
       PROGRAM-ID. FRONT-CONTROLLER.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       COPY REQUEST.
       COPY RESPONSE.

       PROCEDURE DIVISION.
       MAIN-LINE.
           CALL 'REQUEST-CAPTURE' USING REQUEST
           CALL 'HTTP-KERNEL'     USING REQUEST RESPONSE
           CALL 'RESPONSE-SEND'   USING RESPONSE
           STOP RUN.
