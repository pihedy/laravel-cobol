      *> routes/API.cbl - RACF-protected, naturally.
       IDENTIFICATION DIVISION.
       PROGRAM-ID. API-ROUTES.

       PROCEDURE DIVISION.
           CALL 'ROUTE-GET' USING BY CONTENT '/api/users'
                                  BY CONTENT 'API-USER-CONTROLLER'
                                  BY CONTENT 'INDEX'.
           CALL 'ROUTE-MIDDLEWARE' USING BY CONTENT 'AUTH'.

           CALL 'ROUTE-GET' USING BY CONTENT '/api/users/{id}'
                                  BY CONTENT 'API-USER-CONTROLLER'
                                  BY CONTENT 'SHOW'.
           CALL 'ROUTE-MIDDLEWARE' USING BY CONTENT 'AUTH'.
           GOBACK.
