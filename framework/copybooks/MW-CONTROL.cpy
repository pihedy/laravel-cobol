      *> ---------------------------------------------------------
      *> MW-CONTROL - what PHP calls a $next closure.
      *> Set MW-NEXT to 'N' to stop the request in its tracks.
      *> ---------------------------------------------------------
       01  MW-CONTROL.
           05  MW-PHASE               PIC X(6).
               88  MW-BEFORE          VALUE 'BEFORE'.
               88  MW-AFTER           VALUE 'AFTER'.
           05  MW-NEXT                PIC X.
               88  MW-PASS            VALUE 'Y'.
               88  MW-HALT            VALUE 'N'.
