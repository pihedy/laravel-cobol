      *> app/Models/USER-COLLECTION.cpy - a Collection. Fixed size.
      *> If you need more than 100 users, you need a bigger shop.
       01  USER-COLLECTION.
           05  UC-COUNT               PIC 9(3).
           05  UC-ITEM OCCURS 100 TIMES.
               10  UC-ID              PIC 9(9).
               10  UC-NAME            PIC X(60).
               10  UC-EMAIL           PIC X(120).
               10  UC-CREATED-AT      PIC X(26).
