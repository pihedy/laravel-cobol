      *> The Blade compiler. Supports:
      *>   {{ KEY }}     escaped output
      *>   {!! KEY !!}   raw output
      *>   @csrf         the hidden _token field
      *>   @livewireScripts   PF keys: F3 exit, F7/F8 scroll,
      *>                      F12 cancel. F5 is your browser.
      *> resources/views/users/show.blade.html  <-  'users.show'
       IDENTIFICATION DIVISION.
       PROGRAM-ID. VIEW-COMPILE.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT VIEW-FILE ASSIGN TO DYNAMIC WS-PATH
               ORGANIZATION IS LINE SEQUENTIAL
               FILE STATUS IS WS-FS.

       DATA DIVISION.
       FILE SECTION.
       FD  VIEW-FILE.
       01  VIEW-LINE                  PIC X(1000).

       WORKING-STORAGE SECTION.
       01  WS-FS                      PIC XX.
       01  WS-EOF                     PIC X.
       01  WS-VIEW                    PIC X(100).
       01  WS-PATH                    PIC X(200).
       01  WS-LINE                    PIC X(1004).
       01  WS-LEN                     PIC S9(9) COMP-5.
       01  WS-I                       PIC S9(9) COMP-5.
       01  WS-J                       PIC S9(9) COMP-5.
       01  WS-K                       PIC S9(9) COMP-5.
       01  WS-KEY                     PIC X(30).
       01  WS-ESCAPE                  PIC X.
       01  WS-VAL-LEN                 PIC S9(9) COMP-5.
       01  WS-C                       PIC S9(9) COMP-5.
       01  WS-CAP                     PIC S9(9) COMP-5.
       01  WS-OUT-LEN                 PIC S9(9) COMP-5.
       01  WS-APP-KEY                 PIC X(100).
       01  WS-BUF                     PIC X(200).
       01  WS-BUF-LEN                 PIC S9(9) COMP-5.

       LINKAGE SECTION.
       01  LK-VIEW                    PIC X ANY LENGTH.
       COPY VIEW-DATA.
       01  LK-OUT                     PIC X ANY LENGTH.
       01  LK-OUT-LEN                 PIC 9(6).

       PROCEDURE DIVISION USING LK-VIEW VIEW-DATA
                                LK-OUT LK-OUT-LEN.
       MAIN-LINE.
           MOVE FUNCTION LENGTH(LK-OUT) TO WS-CAP
           MOVE 0 TO WS-OUT-LEN
           MOVE LK-VIEW TO WS-VIEW
           INSPECT WS-VIEW REPLACING ALL '.' BY '/'
           MOVE SPACES TO WS-PATH
           STRING 'resources/views/'   DELIMITED BY SIZE
                  WS-VIEW              DELIMITED BY SPACE
                  '.blade.html'        DELIMITED BY SIZE
                  INTO WS-PATH
           END-STRING

           OPEN INPUT VIEW-FILE
           IF WS-FS NOT = '00'
               MOVE SPACES TO WS-BUF
               STRING 'View [' FUNCTION TRIM(LK-VIEW)
                      '] not found.' DELIMITED BY SIZE
                      INTO WS-BUF
               END-STRING
               PERFORM APPEND-BUF
               MOVE WS-OUT-LEN TO LK-OUT-LEN
               GOBACK
           END-IF

           MOVE 'N' TO WS-EOF
           PERFORM UNTIL WS-EOF = 'Y'
               READ VIEW-FILE
                   AT END MOVE 'Y' TO WS-EOF
                   NOT AT END PERFORM COMPILE-LINE
               END-READ
           END-PERFORM
           CLOSE VIEW-FILE
           MOVE WS-OUT-LEN TO LK-OUT-LEN
           GOBACK.

       COMPILE-LINE.
           MOVE VIEW-LINE TO WS-LINE
           IF FUNCTION TRIM(WS-LINE) = '@csrf'
               PERFORM EMIT-CSRF
               PERFORM APPEND-NEWLINE
               EXIT PARAGRAPH
           END-IF
           IF FUNCTION TRIM(WS-LINE) = '@livewireScripts'
               PERFORM EMIT-LIVEWIRE
               EXIT PARAGRAPH
           END-IF
           PERFORM VARYING WS-LEN FROM 1000 BY -1
                   UNTIL WS-LEN = 0
                      OR WS-LINE(WS-LEN:1) NOT = SPACE
           END-PERFORM

           MOVE 1 TO WS-I
           PERFORM UNTIL WS-I > WS-LEN
               EVALUATE TRUE
                   WHEN WS-LINE(WS-I:3) = '{!!'
                       MOVE 'N' TO WS-ESCAPE
                       PERFORM EMIT-RAW-TAG
                   WHEN WS-LINE(WS-I:2) = '{{'
                       MOVE 'Y' TO WS-ESCAPE
                       PERFORM EMIT-ECHO-TAG
                   WHEN OTHER
                       PERFORM APPEND-CHAR
                       ADD 1 TO WS-I
               END-EVALUATE
           END-PERFORM
           PERFORM APPEND-NEWLINE.

       EMIT-ECHO-TAG.
           PERFORM VARYING WS-J FROM WS-I BY 1
                   UNTIL WS-J > WS-LEN OR WS-LINE(WS-J:2) = '}}'
           END-PERFORM
           IF WS-J > WS-LEN OR WS-J - WS-I < 3
               PERFORM APPEND-CHAR
               ADD 1 TO WS-I
               EXIT PARAGRAPH
           END-IF
           MOVE FUNCTION TRIM(WS-LINE(WS-I + 2:WS-J - WS-I - 2))
               TO WS-KEY
           PERFORM EMIT-VALUE
           COMPUTE WS-I = WS-J + 2.

       EMIT-RAW-TAG.
           PERFORM VARYING WS-J FROM WS-I BY 1
                   UNTIL WS-J > WS-LEN OR WS-LINE(WS-J:3) = '!!}'
           END-PERFORM
           IF WS-J > WS-LEN OR WS-J - WS-I < 4
               PERFORM APPEND-CHAR
               ADD 1 TO WS-I
               EXIT PARAGRAPH
           END-IF
           MOVE FUNCTION TRIM(WS-LINE(WS-I + 3:WS-J - WS-I - 3))
               TO WS-KEY
           PERFORM EMIT-VALUE
           COMPUTE WS-I = WS-J + 3.

       EMIT-VALUE.
           PERFORM VARYING WS-K FROM 1 BY 1
                   UNTIL WS-K > VD-COUNT OR VD-KEY(WS-K) = WS-KEY
           END-PERFORM
           IF WS-K > VD-COUNT OR VD-VALUE(WS-K) = SPACES
               EXIT PARAGRAPH
           END-IF
           MOVE FUNCTION LENGTH(
                    FUNCTION TRIM(VD-VALUE(WS-K) TRAILING))
               TO WS-VAL-LEN
           IF WS-ESCAPE = 'N'
               IF WS-OUT-LEN + WS-VAL-LEN <= WS-CAP
                   MOVE VD-VALUE(WS-K)(1:WS-VAL-LEN)
                       TO LK-OUT(WS-OUT-LEN + 1:WS-VAL-LEN)
                   ADD WS-VAL-LEN TO WS-OUT-LEN
               END-IF
               EXIT PARAGRAPH
           END-IF
           PERFORM VARYING WS-C FROM 1 BY 1 UNTIL WS-C > WS-VAL-LEN
               EVALUATE VD-VALUE(WS-K)(WS-C:1)
                   WHEN '<'  MOVE '&lt;'   TO WS-BUF
                   WHEN '>'  MOVE '&gt;'   TO WS-BUF
                   WHEN '&'  MOVE '&amp;'  TO WS-BUF
                   WHEN '"'  MOVE '&quot;' TO WS-BUF
                   WHEN OTHER
                       MOVE VD-VALUE(WS-K)(WS-C:1) TO WS-BUF
               END-EVALUATE
               IF WS-BUF = SPACES
                   MOVE 1 TO WS-BUF-LEN
                   PERFORM APPEND-BUF-N
               ELSE
                   PERFORM APPEND-BUF
               END-IF
           END-PERFORM.

       EMIT-CSRF.
           CALL 'ENV' USING BY CONTENT 'APP_KEY' BY REFERENCE WS-APP-KEY
           MOVE SPACES TO WS-BUF
           STRING '<input type="hidden" name="_token" value="'
                  DELIMITED BY SIZE
                  FUNCTION TRIM(WS-APP-KEY) DELIMITED BY SIZE
                  '">' DELIMITED BY SIZE
                  INTO WS-BUF
           END-STRING
           PERFORM APPEND-BUF.

      *> Livewire for 3270 and 5250 terminals. The server pushes
      *> nothing; the user presses a key. Very enterprise.
       EMIT-LIVEWIRE.
           MOVE '<script>' TO WS-BUF
           PERFORM APPEND-JS-LINE
           MOVE '/* Livewire for 3270 and 5250 terminals. */'
               TO WS-BUF
           PERFORM APPEND-JS-LINE
           MOVE '/* F5 refreshes. Your browser shipped it. */'
               TO WS-BUF
           PERFORM APPEND-JS-LINE
           MOVE 'addEventListener("keydown", function (e) {'
               TO WS-BUF
           PERFORM APPEND-JS-LINE
           MOVE '  var x = document.querySelector("[data-pf=exit]");'
               TO WS-BUF
           PERFORM APPEND-JS-LINE
           MOVE '  var pf = {' TO WS-BUF
           PERFORM APPEND-JS-LINE
           MOVE '    F3: function () { if (x) location = x.href; },'
               TO WS-BUF
           PERFORM APPEND-JS-LINE
           MOVE '    F7: function () { scrollBy(0, -innerHeight); },'
               TO WS-BUF
           PERFORM APPEND-JS-LINE
           MOVE '    F8: function () { scrollBy(0, innerHeight); },'
               TO WS-BUF
           PERFORM APPEND-JS-LINE
           MOVE '    F12: function () { history.back(); }' TO WS-BUF
           PERFORM APPEND-JS-LINE
           MOVE '  }[e.key];' TO WS-BUF
           PERFORM APPEND-JS-LINE
           MOVE '  if (pf) { e.preventDefault(); pf(); }' TO WS-BUF
           PERFORM APPEND-JS-LINE
           MOVE '});' TO WS-BUF
           PERFORM APPEND-JS-LINE
           MOVE '</script>' TO WS-BUF
           PERFORM APPEND-JS-LINE.

       APPEND-JS-LINE.
           PERFORM APPEND-BUF
           PERFORM APPEND-NEWLINE.

       APPEND-CHAR.
           IF WS-OUT-LEN < WS-CAP
               ADD 1 TO WS-OUT-LEN
               MOVE WS-LINE(WS-I:1) TO LK-OUT(WS-OUT-LEN:1)
           END-IF.

       APPEND-NEWLINE.
           IF WS-OUT-LEN < WS-CAP
               ADD 1 TO WS-OUT-LEN
               MOVE X'0A' TO LK-OUT(WS-OUT-LEN:1)
           END-IF.

       APPEND-BUF.
           MOVE FUNCTION LENGTH(FUNCTION TRIM(WS-BUF TRAILING))
               TO WS-BUF-LEN
           PERFORM APPEND-BUF-N.

       APPEND-BUF-N.
           IF WS-OUT-LEN + WS-BUF-LEN <= WS-CAP
               MOVE WS-BUF(1:WS-BUF-LEN)
                   TO LK-OUT(WS-OUT-LEN + 1:WS-BUF-LEN)
               ADD WS-BUF-LEN TO WS-OUT-LEN
           END-IF.
