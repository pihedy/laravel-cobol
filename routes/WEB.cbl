      *> routes/WEB.cbl
       IDENTIFICATION DIVISION.
       PROGRAM-ID. WEB-ROUTES.

       PROCEDURE DIVISION.
           CALL 'ROUTE-GET' USING BY CONTENT '/'
                                  BY CONTENT 'WELCOME-CONTROLLER'
                                  BY CONTENT 'INDEX'.

           CALL 'ROUTE-GET' USING BY CONTENT '/users'
                                  BY CONTENT 'USER-CONTROLLER'
                                  BY CONTENT 'INDEX'.

           CALL 'ROUTE-GET' USING BY CONTENT '/users/{id}'
                                  BY CONTENT 'USER-CONTROLLER'
                                  BY CONTENT 'SHOW'.

           CALL 'ROUTE-POST' USING BY CONTENT '/users'
                                   BY CONTENT 'USER-CONTROLLER'
                                   BY CONTENT 'STORE'.
           GOBACK.
