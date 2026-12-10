       IDENTIFICATION DIVISION. 
       PROGRAM-ID. EXERCICE1.
       AUTHOR "Inès".

       DATA DIVISION. 
       WORKING-STORAGE SECTION. 
       01 WS-PRODUCT-NAME  PIC X(20).
       01 WS-HT-MIN-AMOUNT PIC 9(3)V99   VALUE 100.
       01 WS-DISCOUNT-FACTOR PIC 9(3)V99   VALUE 0.9.
       01 WS-TVA-FACTOR      PIC 9(3)V99   VALUE 1.20.
       01 WS-HT-PRICE      PIC 9(6)V99.
       01 WS-HT-DISCOUNTED PIC 9(6)V99.
       01 WS-TTC-PRICE     PIC ZZZ,ZZ9.99.
       

       PROCEDURE DIVISION.
           DISPLAY "Quel est le nom de votre produit ?".
           ACCEPT WS-PRODUCT-NAME.
           DISPLAY "Quel est le prix ?".
           ACCEPT WS-HT-PRICE.
      
      *    Vérification si le prix HT est supérieur au prix minimum pour
      *    Obtenir la remise de 10%.
      *    Si c'est le cas, la variable WS-HT-DISCOUNTED contiendra le
      *    prix HT remisé de 10%. le prix TTC sera ensuite calculé sur 
      *    le prix HT remisé x le coeff multiplicateur de la TVA.
      *    Sinon, le prix TTC sera calculé sur le prix HT non remisé
      *    x coeff multiplicateur de TVA.
           IF WS-HT-PRICE > WS-HT-MIN-AMOUNT 
           THEN
              COMPUTE WS-HT-DISCOUNTED ROUNDED = WS-HT-PRICE * 
              WS-DISCOUNT-FACTOR 
              COMPUTE WS-TTC-PRICE ROUNDED = WS-HT-DISCOUNTED * 
              WS-TVA-FACTOR
           ELSE
           COMPUTE WS-TTC-PRICE ROUNDED = WS-HT-PRICE * WS-TVA-FACTOR 
           END-IF.
         

           DISPLAY FUNCTION TRIM(WS-PRODUCT-NAME)
                   " : "
                   FUNCTION TRIM(WS-TTC-PRICE)
                   " EUR TTC".
           STOP RUN.
