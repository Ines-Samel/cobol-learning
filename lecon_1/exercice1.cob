       IDENTIFICATION DIVISION. 
       PROGRAM-ID. EXERCICE1.
       AUTHOR "Inès".

       DATA DIVISION. 
       WORKING-STORAGE SECTION. 
       01 WS-PRODUCT-NAME PIC X(20).
       01 WS-HT-PRICE PIC 9(6)V99.
       01 WS-TTC-PRICE PIC ZZZ,ZZ9.99.
       

       PROCEDURE DIVISION.
           DISPLAY "Quel est le nom de votre produit ?".
           ACCEPT WS-PRODUCT-NAME.
           DISPLAY "Quel est le prix ?".
           ACCEPT WS-HT-PRICE.
      
      *    Vérification si le prix HT est supérieur à 100€
      *    Si c'est le cas, la variable WS-HT-PRICE contiendra le prix 
      *    HT -10%. Sinon, le prix HT sans remise est calculé + TVA 
           IF WS-HT-PRICE > 100 
           THEN COMPUTE WS-HT-PRICE ROUNDED = WS-HT-PRICE * 0.9 
           END-IF.

           COMPUTE WS-TTC-PRICE ROUNDED = WS-HT-PRICE * 1.2.
         

           DISPLAY FUNCTION TRIM(WS-PRODUCT-NAME) " : " 
           FUNCTION TRIM(WS-TTC-PRICE) " EUR TTC".
           STOP RUN.
