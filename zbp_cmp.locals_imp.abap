CLASS lcl_cmp IMPLEMENTATION.
  METHOD setInitial.
    MODIFY ENTITIES OF ZI_CustomerComplaint IN LOCAL MODE
      ENTITY Cmp UPDATE FIELDS ( Status )
      WITH VALUE #( FOR key IN keys ( %tky = key-%tky Status = 'N' ) ).
  ENDMETHOD.
  METHOD validateData.
    READ ENTITIES OF ZI_CustomerComplaint IN LOCAL MODE
      ENTITY Cmp ALL FIELDS WITH CORRESPONDING #( keys ) RESULT DATA(rows).
    LOOP AT rows INTO DATA(row).
      IF row-Subject IS INITIAL.
        APPEND VALUE #( %tky = row-%tky ) TO failed-Cmp.
        APPEND VALUE #( %tky = row-%tky
          %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                        text = 'Complaint subject is required' ) ) TO reported-Cmp.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.
  METHOD resolve.
    READ ENTITIES OF ZI_CustomerComplaint IN LOCAL MODE
      ENTITY Cmp ALL FIELDS WITH CORRESPONDING #( keys ) RESULT DATA(rows).
    LOOP AT rows INTO DATA(row).
      DATA lv_status TYPE c LENGTH 1.
      IF row-Subject IS NOT INITIAL.
        lv_status = 'R'.
      ELSE.
        lv_status = 'N'.
      ENDIF.
      MODIFY ENTITIES OF ZI_CustomerComplaint IN LOCAL MODE
        ENTITY Cmp UPDATE FIELDS ( Status )
        WITH VALUE #( ( %tky = row-%tky Status = lv_status ) ).
    ENDLOOP.
    READ ENTITIES OF ZI_CustomerComplaint IN LOCAL MODE
      ENTITY Cmp ALL FIELDS WITH CORRESPONDING #( keys ) RESULT DATA(updated).
    result = VALUE #( FOR item IN updated ( %tky = item-%tky %param = item ) ).
  ENDMETHOD.
ENDCLASS.
