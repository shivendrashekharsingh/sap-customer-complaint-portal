CLASS lcl_cmp DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS setInitial FOR DETERMINE ON MODIFY
      IMPORTING keys FOR Cmp~setInitial.
    METHODS validateData FOR VALIDATE ON SAVE
      IMPORTING keys FOR Cmp~validateData.
    METHODS resolve FOR MODIFY
      IMPORTING keys FOR ACTION Cmp~resolve RESULT result.
ENDCLASS.
