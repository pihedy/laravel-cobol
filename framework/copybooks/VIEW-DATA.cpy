      *> ---------------------------------------------------------
      *> VIEW-DATA - the array you would pass to view().
      *> ---------------------------------------------------------
       01  VIEW-DATA.
           05  VD-COUNT               PIC 9(2).
           05  VD-ENTRY OCCURS 20 TIMES.
               10  VD-KEY             PIC X(30).
               10  VD-VALUE           PIC X(16000).
