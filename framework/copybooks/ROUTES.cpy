      *> ---------------------------------------------------------
      *> ROUTE-TABLE - the route collection. EXTERNAL, because a
      *> service container is just shared memory with a nice name.
      *> ---------------------------------------------------------
       01  ROUTE-TABLE IS EXTERNAL.
           05  RT-COUNT               PIC 9(3).
           05  RT-ROUTE OCCURS 50 TIMES.
               10  RT-METHOD          PIC X(8).
               10  RT-URI             PIC X(100).
               10  RT-CONTROLLER      PIC X(30).
               10  RT-ACTION          PIC X(30).
               10  RT-MW-COUNT        PIC 9(2).
               10  RT-MIDDLEWARE OCCURS 5 TIMES
                                      PIC X(30).
