      *> Request::capture() - reads the CGI environment.
       IDENTIFICATION DIVISION.
       PROGRAM-ID. REQUEST-CAPTURE.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  WS-URI                     PIC X(1200).
       01  WS-CONTENT-LENGTH          PIC X(10).
       01  WS-LEN                     PIC 9(5).
       01  WS-SRC                     PIC X(4000).
       01  WS-SRC-LEN                 PIC 9(5).
       01  WS-PTR                     PIC 9(5).
       01  WS-PAIR                    PIC X(400).
       01  WS-NAME                    PIC X(200).
       01  WS-RAW                     PIC X(200).
       01  WS-DECODED                 PIC X(200).
       01  WS-I                       PIC 9(4).
       01  WS-O                       PIC 9(4).
       01  WS-RAW-LEN                 PIC 9(4).
       01  WS-HEX                     PIC X(16)
                                      VALUE '0123456789ABCDEF'.
       01  WS-HI                      PIC 9(2).
       01  WS-LO                      PIC 9(2).
       01  WS-CH                      PIC X.

       LINKAGE SECTION.
       COPY REQUEST.

       PROCEDURE DIVISION USING REQUEST.
       MAIN-LINE.
           INITIALIZE REQUEST
           ACCEPT REQ-METHOD FROM ENVIRONMENT 'REQUEST_METHOD'
           IF REQ-METHOD = SPACES
               MOVE 'GET' TO REQ-METHOD
           END-IF
           MOVE FUNCTION UPPER-CASE(REQ-METHOD) TO REQ-METHOD

           ACCEPT WS-URI FROM ENVIRONMENT 'REQUEST_URI'
           UNSTRING WS-URI DELIMITED BY '?'
               INTO REQ-PATH REQ-QUERY
           END-UNSTRING
           IF REQ-PATH = SPACES
               MOVE '/' TO REQ-PATH
           END-IF
           PERFORM STRIP-TRAILING-SLASH

           ACCEPT REQ-RACF-USER
               FROM ENVIRONMENT 'HTTP_X_RACF_USER'
           MOVE FUNCTION UPPER-CASE(REQ-RACF-USER) TO REQ-RACF-USER

           IF REQ-METHOD = 'POST'
               ACCEPT WS-CONTENT-LENGTH
                   FROM ENVIRONMENT 'CONTENT_LENGTH'
               IF FUNCTION TRIM(WS-CONTENT-LENGTH) NOT = SPACES
                  AND FUNCTION NUMVAL(WS-CONTENT-LENGTH) > 0
                   ACCEPT REQ-BODY
               END-IF
           END-IF

           MOVE REQ-QUERY TO WS-SRC
           PERFORM PARSE-PAIRS
           MOVE REQ-BODY TO WS-SRC
           PERFORM PARSE-PAIRS
           GOBACK.

       STRIP-TRAILING-SLASH.
           MOVE FUNCTION LENGTH(FUNCTION TRIM(REQ-PATH TRAILING))
               TO WS-LEN
           IF WS-LEN > 1 AND REQ-PATH(WS-LEN:1) = '/'
               MOVE SPACE TO REQ-PATH(WS-LEN:1)
           END-IF.

      *> Parses a=b&c=d into REQ-INPUT. Both query and body.
       PARSE-PAIRS.
           IF WS-SRC = SPACES
               EXIT PARAGRAPH
           END-IF
           MOVE FUNCTION LENGTH(FUNCTION TRIM(WS-SRC TRAILING))
               TO WS-SRC-LEN
           MOVE 1 TO WS-PTR
           PERFORM UNTIL WS-PTR > WS-SRC-LEN
                      OR REQ-INPUT-COUNT >= 20
               MOVE SPACES TO WS-PAIR WS-NAME WS-RAW
               UNSTRING WS-SRC(1:WS-SRC-LEN) DELIMITED BY '&'
                   INTO WS-PAIR WITH POINTER WS-PTR
               END-UNSTRING
               UNSTRING WS-PAIR DELIMITED BY '='
                   INTO WS-NAME WS-RAW
               END-UNSTRING
               IF WS-NAME NOT = SPACES
                   ADD 1 TO REQ-INPUT-COUNT
                   MOVE WS-NAME TO REQ-INPUT-NAME(REQ-INPUT-COUNT)
                   PERFORM URL-DECODE
                   MOVE WS-DECODED
                       TO REQ-INPUT-VALUE(REQ-INPUT-COUNT)
               END-IF
           END-PERFORM.

       URL-DECODE.
           MOVE SPACES TO WS-DECODED
           IF WS-RAW = SPACES
               EXIT PARAGRAPH
           END-IF
           MOVE FUNCTION LENGTH(FUNCTION TRIM(WS-RAW TRAILING))
               TO WS-RAW-LEN
           MOVE 1 TO WS-I
           MOVE 0 TO WS-O
           PERFORM UNTIL WS-I > WS-RAW-LEN
               ADD 1 TO WS-O
               EVALUATE TRUE
                   WHEN WS-RAW(WS-I:1) = '+'
                       MOVE SPACE TO WS-DECODED(WS-O:1)
                       ADD 1 TO WS-I
                   WHEN WS-RAW(WS-I:1) = '%'
                        AND WS-I + 2 <= WS-RAW-LEN
                       PERFORM DECODE-HEX
                       ADD 3 TO WS-I
                   WHEN OTHER
                       MOVE WS-RAW(WS-I:1) TO WS-DECODED(WS-O:1)
                       ADD 1 TO WS-I
               END-EVALUATE
           END-PERFORM.

       DECODE-HEX.
           MOVE 0 TO WS-HI WS-LO
           MOVE FUNCTION UPPER-CASE(WS-RAW(WS-I + 1:1)) TO WS-CH
           INSPECT WS-HEX TALLYING WS-HI
               FOR CHARACTERS BEFORE INITIAL WS-CH
           MOVE FUNCTION UPPER-CASE(WS-RAW(WS-I + 2:1)) TO WS-CH
           INSPECT WS-HEX TALLYING WS-LO
               FOR CHARACTERS BEFORE INITIAL WS-CH
           MOVE FUNCTION CHAR(WS-HI * 16 + WS-LO + 1)
               TO WS-DECODED(WS-O:1).
