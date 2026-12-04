      *> ---------------------------------------------------------
      *> MIDDLEWARE-STACK - global middleware, appended by the app.
      *> ---------------------------------------------------------
       01  MIDDLEWARE-STACK IS EXTERNAL.
           05  MW-GLOBAL-COUNT        PIC 9(2).
           05  MW-GLOBAL OCCURS 10 TIMES
                                      PIC X(30).
