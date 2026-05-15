*"* ZDMS — ArchiveLink adapter. Generated (phase 2).
*"* Optional zif_zdms_archivelink_exit runs before/after each FM call.
CLASS zcl_zdms_archivelink DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES zif_zdms_archivelink.
    METHODS constructor
      IMPORTING !io_exit TYPE REF TO zif_zdms_archivelink_exit OPTIONAL.
  PRIVATE SECTION.
    DATA mo_exit TYPE REF TO zif_zdms_archivelink_exit.
ENDCLASS.

CLASS zcl_zdms_archivelink IMPLEMENTATION.

  METHOD constructor.
    mo_exit = io_exit.
  ENDMETHOD.

  METHOD zif_zdms_archivelink~archivobject_get_table.
    DATA l_all_components TYPE TOAOM-AR_STATUS.
    DATA l_archiv_doc_id TYPE SAPB-SAPADOKID.
    DATA l_archiv_id TYPE TOAAR-ARCHIV_ID.
    DATA l_compid TYPE HTTP_API-COMPID.
    DATA l_document_type TYPE TOADD-DOC_TYPE.
    DATA l_signature TYPE TOAOM-AR_STATUS.
    DATA l_binlength TYPE SAPB-LENGTH.
    DATA l_length TYPE SAPB-LENGTH.
    DATA l_archivobject TYPE zif_zdms_types=>tt_docs.
    DATA l_binarchivobject TYPE zif_zdms_types=>tt_tbl1024.
    l_all_components = all_components.
    l_archiv_doc_id = archiv_doc_id.
    l_archiv_id = archiv_id.
    l_compid = compid.
    l_document_type = document_type.
    l_signature = signature.
    l_archivobject = archivobject.
    l_binarchivobject = binarchivobject.

    IF mo_exit IS BOUND.
      mo_exit->before_archivobject_get_table( CHANGING
        all_components = l_all_components
        archiv_doc_id = l_archiv_doc_id
        archiv_id = l_archiv_id
        compid = l_compid
        document_type = l_document_type
        signature = l_signature
        binlength = l_binlength
        length = l_length
        archivobject = l_archivobject
        binarchivobject = l_binarchivobject ).
    ENDIF.

    CALL FUNCTION 'ARCHIVOBJECT_GET_TABLE'
      EXPORTING
        ALL_COMPONENTS = l_all_components
        ARCHIV_DOC_ID  = l_archiv_doc_id
        ARCHIV_ID      = l_archiv_id
        COMPID         = l_compid
        DOCUMENT_TYPE  = l_document_type
        SIGNATURE      = l_signature
      IMPORTING
        BINLENGTH = l_binlength
        LENGTH    = l_length
      TABLES
        ARCHIVOBJECT    = l_archivobject
        BINARCHIVOBJECT = l_binarchivobject
      EXCEPTIONS
        ERROR_ARCHIV             = 1
        ERROR_COMMUNICATIONTABLE = 2
        ERROR_KERNEL             = 3
        OTHERS                   = 4.
    IF sy-subrc <> 0.
      RAISE EXCEPTION NEW zcx_zdms_error( ).
    ENDIF.

    IF mo_exit IS BOUND.
      mo_exit->after_archivobject_get_table( CHANGING
        all_components = l_all_components
        archiv_doc_id = l_archiv_doc_id
        archiv_id = l_archiv_id
        compid = l_compid
        document_type = l_document_type
        signature = l_signature
        binlength = l_binlength
        length = l_length
        archivobject = l_archivobject
        binarchivobject = l_binarchivobject ).
    ENDIF.

    binlength = l_binlength.
    length = l_length.
    archivobject = l_archivobject.
    binarchivobject = l_binarchivobject.
  ENDMETHOD.

  METHOD zif_zdms_archivelink~archivobject_display.
    DATA l_archiv_doc_id TYPE SAPB-SAPADOKID.
    DATA l_archiv_doc_index TYPE SAPB-SAPADOKID.
    DATA l_archiv_id TYPE TOAAR-ARCHIV_ID.
    DATA l_ar_object TYPE TOAV0-AR_OBJECT.
    DATA l_dalength TYPE TOADL-DATALENGTH.
    DATA l_doc_type TYPE TOAOM-DOC_TYPE.
    DATA l_eof TYPE string.
    DATA l_language TYPE string.
    DATA l_multiple TYPE string.
    DATA l_noget TYPE string.
    DATA l_objecttype TYPE TOAV0-SAP_OBJECT.
    DATA l_object_id TYPE TOAV0-OBJECT_ID.
    DATA l_pathoffile TYPE string.
    DATA l_pfstatus TYPE SYST-PFKEY.
    DATA l_positioninalffile TYPE string.
    DATA l_report TYPE RS38M-PROGRAMM.
    DATA l_sign TYPE SAPB-SAPBZZ.
    DATA l_window_id TYPE SAPB-SAPWINID.
    DATA l_window_title TYPE SAPB-SAPWINTITL.
    DATA l_returncode TYPE string.
    DATA l_dispdocs TYPE zif_zdms_types=>tt_toadi.
    l_archiv_doc_id = archiv_doc_id.
    l_archiv_doc_index = archiv_doc_index.
    l_archiv_id = archiv_id.
    l_ar_object = ar_object.
    l_dalength = dalength.
    l_doc_type = doc_type.
    l_eof = eof.
    l_language = language.
    l_multiple = multiple.
    l_noget = noget.
    l_objecttype = objecttype.
    l_object_id = object_id.
    l_pathoffile = pathoffile.
    l_pfstatus = pfstatus.
    l_positioninalffile = positioninalffile.
    l_report = report.
    l_sign = sign.
    l_window_id = window_id.
    l_window_title = window_title.
    l_dispdocs = dispdocs.

    IF mo_exit IS BOUND.
      mo_exit->before_archivobject_display( CHANGING
        archiv_doc_id = l_archiv_doc_id
        archiv_doc_index = l_archiv_doc_index
        archiv_id = l_archiv_id
        ar_object = l_ar_object
        dalength = l_dalength
        doc_type = l_doc_type
        eof = l_eof
        language = l_language
        multiple = l_multiple
        noget = l_noget
        objecttype = l_objecttype
        object_id = l_object_id
        pathoffile = l_pathoffile
        pfstatus = l_pfstatus
        positioninalffile = l_positioninalffile
        report = l_report
        sign = l_sign
        window_id = l_window_id
        window_title = l_window_title
        returncode = l_returncode
        dispdocs = l_dispdocs ).
    ENDIF.

    CALL FUNCTION 'ARCHIVOBJECT_DISPLAY'
      EXPORTING
        ARCHIV_DOC_ID     = l_archiv_doc_id
        ARCHIV_DOC_INDEX  = l_archiv_doc_index
        ARCHIV_ID         = l_archiv_id
        AR_OBJECT         = l_ar_object
        DALENGTH          = l_dalength
        DOC_TYPE          = l_doc_type
        EOF               = l_eof
        LANGUAGE          = l_language
        MULTIPLE          = l_multiple
        NOGET             = l_noget
        OBJECTTYPE        = l_objecttype
        OBJECT_ID         = l_object_id
        PATHOFFILE        = l_pathoffile
        PFSTATUS          = l_pfstatus
        POSITIONINALFFILE = l_positioninalffile
        REPORT            = l_report
        SIGN              = l_sign
        WINDOW_ID         = l_window_id
        WINDOW_TITLE      = l_window_title
      IMPORTING
        RETURNCODE = l_returncode
      TABLES
        DISPDOCS = l_dispdocs
      EXCEPTIONS
        ERROR_ARCHIV             = 1
        ERROR_COMMUNICATIONTABLE = 2
        ERROR_KERNEL             = 3
        OTHERS                   = 4.
    IF sy-subrc <> 0.
      RAISE EXCEPTION NEW zcx_zdms_error( ).
    ENDIF.

    IF mo_exit IS BOUND.
      mo_exit->after_archivobject_display( CHANGING
        archiv_doc_id = l_archiv_doc_id
        archiv_doc_index = l_archiv_doc_index
        archiv_id = l_archiv_id
        ar_object = l_ar_object
        dalength = l_dalength
        doc_type = l_doc_type
        eof = l_eof
        language = l_language
        multiple = l_multiple
        noget = l_noget
        objecttype = l_objecttype
        object_id = l_object_id
        pathoffile = l_pathoffile
        pfstatus = l_pfstatus
        positioninalffile = l_positioninalffile
        report = l_report
        sign = l_sign
        window_id = l_window_id
        window_title = l_window_title
        returncode = l_returncode
        dispdocs = l_dispdocs ).
    ENDIF.

    returncode = l_returncode.
    dispdocs = l_dispdocs.
  ENDMETHOD.

  METHOD zif_zdms_archivelink~archiv_get_connections.
    DATA l_archiv_id TYPE TOAV0-ARCHIV_ID.
    DATA l_arc_doc_id TYPE TOAV0-ARC_DOC_ID.
    DATA l_client TYPE SYST-MANDT.
    DATA l_del_date TYPE TOAV0-DEL_DATE.
    DATA l_documentclass TYPE TOADD-DOC_TYPE.
    DATA l_documenttype TYPE TOAV0-AR_OBJECT.
    DATA l_from_ar_date TYPE TOAV0-AR_DATE.
    DATA l_limit TYPE TOACU-ANZHITLIST.
    DATA l_limited TYPE TOAOM-AR_STATUS.
    DATA l_objecttype TYPE TOAV0-SAP_OBJECT.
    DATA l_object_id TYPE TOAV0-OBJECT_ID.
    DATA l_until_ar_date TYPE TOAV0-AR_DATE.
    DATA l_count TYPE SYST-INDEX.
    DATA l_reducedbyauthority TYPE SAESTATUS.
    DATA l_reducedbylimit TYPE SAESTATUS.
    DATA l_connections TYPE zif_zdms_types=>tt_toav0.
    DATA l_file_attributes TYPE zif_zdms_types=>tt_toaat.
    DATA l_parameter TYPE zif_zdms_types=>tt_toarange_d.
    l_archiv_id = archiv_id.
    l_arc_doc_id = arc_doc_id.
    l_client = client.
    l_del_date = del_date.
    l_documentclass = documentclass.
    l_documenttype = documenttype.
    l_from_ar_date = from_ar_date.
    l_limit = limit.
    l_limited = limited.
    l_objecttype = objecttype.
    l_object_id = object_id.
    l_until_ar_date = until_ar_date.
    l_connections = connections.
    l_file_attributes = file_attributes.
    l_parameter = parameter.

    IF mo_exit IS BOUND.
      mo_exit->before_archiv_get_connections( CHANGING
        archiv_id = l_archiv_id
        arc_doc_id = l_arc_doc_id
        client = l_client
        del_date = l_del_date
        documentclass = l_documentclass
        documenttype = l_documenttype
        from_ar_date = l_from_ar_date
        limit = l_limit
        limited = l_limited
        objecttype = l_objecttype
        object_id = l_object_id
        until_ar_date = l_until_ar_date
        count = l_count
        reducedbyauthority = l_reducedbyauthority
        reducedbylimit = l_reducedbylimit
        connections = l_connections
        file_attributes = l_file_attributes
        parameter = l_parameter ).
    ENDIF.

    CALL FUNCTION 'ARCHIV_GET_CONNECTIONS'
      EXPORTING
        ARCHIV_ID     = l_archiv_id
        ARC_DOC_ID    = l_arc_doc_id
        CLIENT        = l_client
        DEL_DATE      = l_del_date
        DOCUMENTCLASS = l_documentclass
        DOCUMENTTYPE  = l_documenttype
        FROM_AR_DATE  = l_from_ar_date
        LIMIT         = l_limit
        LIMITED       = l_limited
        OBJECTTYPE    = l_objecttype
        OBJECT_ID     = l_object_id
        UNTIL_AR_DATE = l_until_ar_date
      IMPORTING
        COUNT              = l_count
        REDUCEDBYAUTHORITY = l_reducedbyauthority
        REDUCEDBYLIMIT     = l_reducedbylimit
      TABLES
        CONNECTIONS     = l_connections
        FILE_ATTRIBUTES = l_file_attributes
        PARAMETER       = l_parameter
      EXCEPTIONS
        NOTHING_FOUND = 1
        OTHERS        = 2.
    IF sy-subrc <> 0.
      RAISE EXCEPTION NEW zcx_zdms_error( ).
    ENDIF.

    IF mo_exit IS BOUND.
      mo_exit->after_archiv_get_connections( CHANGING
        archiv_id = l_archiv_id
        arc_doc_id = l_arc_doc_id
        client = l_client
        del_date = l_del_date
        documentclass = l_documentclass
        documenttype = l_documenttype
        from_ar_date = l_from_ar_date
        limit = l_limit
        limited = l_limited
        objecttype = l_objecttype
        object_id = l_object_id
        until_ar_date = l_until_ar_date
        count = l_count
        reducedbyauthority = l_reducedbyauthority
        reducedbylimit = l_reducedbylimit
        connections = l_connections
        file_attributes = l_file_attributes
        parameter = l_parameter ).
    ENDIF.

    count = l_count.
    reducedbyauthority = l_reducedbyauthority.
    reducedbylimit = l_reducedbylimit.
    connections = l_connections.
    file_attributes = l_file_attributes.
    parameter = l_parameter.
  ENDMETHOD.

  METHOD zif_zdms_archivelink~archivobject_create_table.
    DATA l_archiv_id TYPE TOAAR-ARCHIV_ID.
    DATA l_arc_doc_id TYPE TOAV0-ARC_DOC_ID.
    DATA l_compid TYPE HTTP_API-COMPID.
    DATA l_document_type TYPE TOADD-DOC_TYPE.
    DATA l_length TYPE SAPB-LENGTH.
    DATA l_signature TYPE TOAOM-AR_STATUS.
    DATA l_vscan_profile TYPE VSCAN_PROFILE.
    DATA l_archiv_doc_id TYPE SAPB-SAPADOKID.
    DATA l_archivobject TYPE zif_zdms_types=>tt_docs.
    DATA l_binarchivobject TYPE zif_zdms_types=>tt_tbl1024.
    DATA l_components TYPE zif_zdms_types=>tt_http_comp.
    l_archiv_id = archiv_id.
    l_arc_doc_id = arc_doc_id.
    l_compid = compid.
    l_document_type = document_type.
    l_length = length.
    l_signature = signature.
    l_vscan_profile = vscan_profile.
    l_archivobject = archivobject.
    l_binarchivobject = binarchivobject.
    l_components = components.

    IF mo_exit IS BOUND.
      mo_exit->before_archivobject_create_table( CHANGING
        archiv_id = l_archiv_id
        arc_doc_id = l_arc_doc_id
        compid = l_compid
        document_type = l_document_type
        length = l_length
        signature = l_signature
        vscan_profile = l_vscan_profile
        archiv_doc_id = l_archiv_doc_id
        archivobject = l_archivobject
        binarchivobject = l_binarchivobject
        components = l_components ).
    ENDIF.

    CALL FUNCTION 'ARCHIVOBJECT_CREATE_TABLE'
      EXPORTING
        ARCHIV_ID     = l_archiv_id
        ARC_DOC_ID    = l_arc_doc_id
        COMPID        = l_compid
        DOCUMENT_TYPE = l_document_type
        LENGTH        = l_length
        SIGNATURE     = l_signature
        VSCAN_PROFILE = l_vscan_profile
      IMPORTING
        ARCHIV_DOC_ID = l_archiv_doc_id
      TABLES
        ARCHIVOBJECT    = l_archivobject
        BINARCHIVOBJECT = l_binarchivobject
        COMPONENTS      = l_components
      EXCEPTIONS
        BLOCKED_BY_POLICY        = 1
        ERROR_ARCHIV             = 2
        ERROR_COMMUNICATIONTABLE = 3
        ERROR_KERNEL             = 4
        OTHERS                   = 5.
    IF sy-subrc <> 0.
      RAISE EXCEPTION NEW zcx_zdms_error( ).
    ENDIF.

    IF mo_exit IS BOUND.
      mo_exit->after_archivobject_create_table( CHANGING
        archiv_id = l_archiv_id
        arc_doc_id = l_arc_doc_id
        compid = l_compid
        document_type = l_document_type
        length = l_length
        signature = l_signature
        vscan_profile = l_vscan_profile
        archiv_doc_id = l_archiv_doc_id
        archivobject = l_archivobject
        binarchivobject = l_binarchivobject
        components = l_components ).
    ENDIF.

    archiv_doc_id = l_archiv_doc_id.
    archivobject = l_archivobject.
    binarchivobject = l_binarchivobject.
    components = l_components.
  ENDMETHOD.

  METHOD zif_zdms_archivelink~archivobject_create_file.
    DATA l_archiv_id TYPE TOAAR-ARCHIV_ID.
    DATA l_document_type TYPE TOADD-DOC_TYPE.
    DATA l_path TYPE SAPB-SAPPFAD.
    DATA l_vscan_profile TYPE VSCAN_PROFILE.
    DATA l_archiv_doc_id TYPE SAPB-SAPADOKID.
    l_archiv_id = archiv_id.
    l_document_type = document_type.
    l_path = path.
    l_vscan_profile = vscan_profile.

    IF mo_exit IS BOUND.
      mo_exit->before_archivobject_create_file( CHANGING
        archiv_id = l_archiv_id
        document_type = l_document_type
        path = l_path
        vscan_profile = l_vscan_profile
        archiv_doc_id = l_archiv_doc_id ).
    ENDIF.

    CALL FUNCTION 'ARCHIVOBJECT_CREATE_FILE'
      EXPORTING
        ARCHIV_ID     = l_archiv_id
        DOCUMENT_TYPE = l_document_type
        PATH          = l_path
        VSCAN_PROFILE = l_vscan_profile
      IMPORTING
        ARCHIV_DOC_ID = l_archiv_doc_id
      EXCEPTIONS
        BLOCKED_BY_POLICY        = 1
        ERROR_ARCHIV             = 2
        ERROR_COMMUNICATIONTABLE = 3
        ERROR_KERNEL             = 4
        ERROR_UPLOAD             = 5
        OTHERS                   = 6
        OTHERS                   = 7.
    IF sy-subrc <> 0.
      RAISE EXCEPTION NEW zcx_zdms_error( ).
    ENDIF.

    IF mo_exit IS BOUND.
      mo_exit->after_archivobject_create_file( CHANGING
        archiv_id = l_archiv_id
        document_type = l_document_type
        path = l_path
        vscan_profile = l_vscan_profile
        archiv_doc_id = l_archiv_doc_id ).
    ENDIF.

    archiv_doc_id = l_archiv_doc_id.
  ENDMETHOD.

  METHOD zif_zdms_archivelink~archivobject_delete.
    DATA l_archiv_doc_id TYPE SAPB-SAPADOKID.
    DATA l_archiv_id TYPE TOAAR-ARCHIV_ID.
    DATA l_ar_date TYPE C.
    DATA l_ar_object TYPE C.
    DATA l_compid TYPE HTTP_API-COMPID.
    DATA l_del_date TYPE C.
    DATA l_doc_type TYPE TOADV-DOC_TYPE.
    DATA l_object_id TYPE C.
    DATA l_sap_object TYPE C.
    DATA l_sign TYPE SAPB-SAPBZZ.
    l_archiv_doc_id = archiv_doc_id.
    l_archiv_id = archiv_id.
    l_ar_date = ar_date.
    l_ar_object = ar_object.
    l_compid = compid.
    l_del_date = del_date.
    l_doc_type = doc_type.
    l_object_id = object_id.
    l_sap_object = sap_object.
    l_sign = sign.

    IF mo_exit IS BOUND.
      mo_exit->before_archivobject_delete( CHANGING
        archiv_doc_id = l_archiv_doc_id
        archiv_id = l_archiv_id
        ar_date = l_ar_date
        ar_object = l_ar_object
        compid = l_compid
        del_date = l_del_date
        doc_type = l_doc_type
        object_id = l_object_id
        sap_object = l_sap_object
        sign = l_sign ).
    ENDIF.

    CALL FUNCTION 'ARCHIVOBJECT_DELETE'
      EXPORTING
        ARCHIV_DOC_ID = l_archiv_doc_id
        ARCHIV_ID     = l_archiv_id
        AR_DATE       = l_ar_date
        AR_OBJECT     = l_ar_object
        COMPID        = l_compid
        DEL_DATE      = l_del_date
        DOC_TYPE      = l_doc_type
        OBJECT_ID     = l_object_id
        SAP_OBJECT    = l_sap_object
        SIGN          = l_sign
      EXCEPTIONS
        ERROR_ARCHIV             = 1
        ERROR_COMMUNICATIONTABLE = 2
        ERROR_KERNEL             = 3
        OTHERS                   = 4.
    IF sy-subrc <> 0.
      RAISE EXCEPTION NEW zcx_zdms_error( ).
    ENDIF.

    IF mo_exit IS BOUND.
      mo_exit->after_archivobject_delete( CHANGING
        archiv_doc_id = l_archiv_doc_id
        archiv_id = l_archiv_id
        ar_date = l_ar_date
        ar_object = l_ar_object
        compid = l_compid
        del_date = l_del_date
        doc_type = l_doc_type
        object_id = l_object_id
        sap_object = l_sap_object
        sign = l_sign ).
    ENDIF.
  ENDMETHOD.

  METHOD zif_zdms_archivelink~archiv_connection_insert.
    DATA l_archiv_id TYPE TOAV0-ARCHIV_ID.
    DATA l_arc_doc_id TYPE TOAV0-ARC_DOC_ID.
    DATA l_ar_date TYPE TOAV0-AR_DATE.
    DATA l_ar_object TYPE TOAOM-AR_OBJECT.
    DATA l_barcode TYPE TOAV0-ARC_DOC_ID.
    DATA l_creator TYPE TOAAT-CREATOR.
    DATA l_del_date TYPE TOAV0-DEL_DATE.
    DATA l_descr TYPE TOAAT-DESCR.
    DATA l_doc_type TYPE TOADV-DOC_TYPE.
    DATA l_filename TYPE TOAAT-FILENAME.
    DATA l_mandant TYPE TOA_ARCAS-MANDANT.
    DATA l_object_id TYPE SAPB-SAPOBJID.
    DATA l_sap_object TYPE TOAOM-SAP_OBJECT.
    l_archiv_id = archiv_id.
    l_arc_doc_id = arc_doc_id.
    l_ar_date = ar_date.
    l_ar_object = ar_object.
    l_barcode = barcode.
    l_creator = creator.
    l_del_date = del_date.
    l_descr = descr.
    l_doc_type = doc_type.
    l_filename = filename.
    l_mandant = mandant.
    l_object_id = object_id.
    l_sap_object = sap_object.

    IF mo_exit IS BOUND.
      mo_exit->before_archiv_connection_insert( CHANGING
        archiv_id = l_archiv_id
        arc_doc_id = l_arc_doc_id
        ar_date = l_ar_date
        ar_object = l_ar_object
        barcode = l_barcode
        creator = l_creator
        del_date = l_del_date
        descr = l_descr
        doc_type = l_doc_type
        filename = l_filename
        mandant = l_mandant
        object_id = l_object_id
        sap_object = l_sap_object ).
    ENDIF.

    CALL FUNCTION 'ARCHIV_CONNECTION_INSERT'
      EXPORTING
        ARCHIV_ID  = l_archiv_id
        ARC_DOC_ID = l_arc_doc_id
        AR_DATE    = l_ar_date
        AR_OBJECT  = l_ar_object
        BARCODE    = l_barcode
        CREATOR    = l_creator
        DEL_DATE   = l_del_date
        DESCR      = l_descr
        DOC_TYPE   = l_doc_type
        FILENAME   = l_filename
        MANDANT    = l_mandant
        OBJECT_ID  = l_object_id
        SAP_OBJECT = l_sap_object
      EXCEPTIONS
        ERROR_CONNECTIONTABLE = 1
        OTHERS                = 2.
    IF sy-subrc <> 0.
      RAISE EXCEPTION NEW zcx_zdms_error( ).
    ENDIF.

    IF mo_exit IS BOUND.
      mo_exit->after_archiv_connection_insert( CHANGING
        archiv_id = l_archiv_id
        arc_doc_id = l_arc_doc_id
        ar_date = l_ar_date
        ar_object = l_ar_object
        barcode = l_barcode
        creator = l_creator
        del_date = l_del_date
        descr = l_descr
        doc_type = l_doc_type
        filename = l_filename
        mandant = l_mandant
        object_id = l_object_id
        sap_object = l_sap_object ).
    ENDIF.
  ENDMETHOD.

ENDCLASS.
