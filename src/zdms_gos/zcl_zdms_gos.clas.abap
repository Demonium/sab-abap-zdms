*"* ZDMS — Generic Object Services (attachments) adapter. Generated (phase 2).
*"* Optional zif_zdms_gos_exit runs before/after each FM call.
CLASS zcl_zdms_gos DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES zif_zdms_gos.
    METHODS constructor
      IMPORTING !io_exit TYPE REF TO zif_zdms_gos_exit OPTIONAL.
  PRIVATE SECTION.
    DATA mo_exit TYPE REF TO zif_zdms_gos_exit.
ENDCLASS.

CLASS zcl_zdms_gos IMPLEMENTATION.

  METHOD constructor.
    mo_exit = io_exit.
  ENDMETHOD.

  METHOD zif_zdms_gos~bds_gos_connections_get.
    DATA l_classname TYPE BAPIBDS01-CLASSNAME.
    DATA l_client TYPE SYST-MANDT.
    DATA l_logical_system TYPE BAPIBDS01-LOG_SYSTEM.
    DATA l_objkey TYPE SWOTOBJID-OBJKEY.
    DATA l_gos_connections TYPE zif_zdms_types=>tt_bdn_con.
    l_classname = classname.
    l_client = client.
    l_logical_system = logical_system.
    l_objkey = objkey.
    l_gos_connections = gos_connections.

    IF mo_exit IS BOUND.
      mo_exit->before_bds_gos_connections_get( CHANGING
        classname = l_classname
        client = l_client
        logical_system = l_logical_system
        objkey = l_objkey
        gos_connections = l_gos_connections ).
    ENDIF.

    CALL FUNCTION 'BDS_GOS_CONNECTIONS_GET'
      EXPORTING
        CLASSNAME      = l_classname
        CLIENT         = l_client
        LOGICAL_SYSTEM = l_logical_system
        OBJKEY         = l_objkey
      TABLES
        GOS_CONNECTIONS = l_gos_connections
      EXCEPTIONS
        INTERNAL_ERROR     = 1
        INTERNAL_GOS_ERROR = 2
        NO_OBJECTS_FOUND   = 3
        OTHERS             = 4.
    IF sy-subrc <> 0.
      RAISE EXCEPTION NEW zcx_zdms_error( ).
    ENDIF.

    IF mo_exit IS BOUND.
      mo_exit->after_bds_gos_connections_get( CHANGING
        classname = l_classname
        client = l_client
        logical_system = l_logical_system
        objkey = l_objkey
        gos_connections = l_gos_connections ).
    ENDIF.

    gos_connections = l_gos_connections.
  ENDMETHOD.

  METHOD zif_zdms_gos~bds_businessdocument_get_url.
    DATA l_classname TYPE BAPIBDS01-CLASSNAME.
    DATA l_classtype TYPE BAPIBDS01-CLASSTYPE.
    DATA l_client TYPE BAPIBDS01-CLIENT.
    DATA l_data_provider_url_only TYPE SYST-DATAR.
    DATA l_logical_system TYPE BAPIBDS01-LOG_SYSTEM.
    DATA l_object_key TYPE BAPIBDS01-OBJKEY.
    DATA l_selected_index TYPE INT2.
    DATA l_standard_url_only TYPE SYST-DATAR.
    DATA l_url_lifetime TYPE BAPIBDS01-URI_LIFE.
    DATA l_url_used_at TYPE SDOK_FBURL.
    DATA l_web_applic_server_url_only TYPE SYST-DATAR.
    DATA l_components TYPE zif_zdms_types=>tt_bapicompon.
    DATA l_signature TYPE zif_zdms_types=>tt_bapisignat.
    DATA l_uris TYPE zif_zdms_types=>tt_bapiuri.
    l_classname = classname.
    l_classtype = classtype.
    l_client = client.
    l_data_provider_url_only = data_provider_url_only.
    l_logical_system = logical_system.
    l_object_key = object_key.
    l_selected_index = selected_index.
    l_standard_url_only = standard_url_only.
    l_url_lifetime = url_lifetime.
    l_url_used_at = url_used_at.
    l_web_applic_server_url_only = web_applic_server_url_only.
    l_components = components.
    l_signature = signature.
    l_uris = uris.

    IF mo_exit IS BOUND.
      mo_exit->before_bds_businessdocument_get_url( CHANGING
        classname = l_classname
        classtype = l_classtype
        client = l_client
        data_provider_url_only = l_data_provider_url_only
        logical_system = l_logical_system
        object_key = l_object_key
        selected_index = l_selected_index
        standard_url_only = l_standard_url_only
        url_lifetime = l_url_lifetime
        url_used_at = l_url_used_at
        web_applic_server_url_only = l_web_applic_server_url_only
        components = l_components
        signature = l_signature
        uris = l_uris ).
    ENDIF.

    CALL FUNCTION 'BDS_BUSINESSDOCUMENT_GET_URL'
      EXPORTING
        CLASSNAME                  = l_classname
        CLASSTYPE                  = l_classtype
        CLIENT                     = l_client
        DATA_PROVIDER_URL_ONLY     = l_data_provider_url_only
        LOGICAL_SYSTEM             = l_logical_system
        OBJECT_KEY                 = l_object_key
        SELECTED_INDEX             = l_selected_index
        STANDARD_URL_ONLY          = l_standard_url_only
        URL_LIFETIME               = l_url_lifetime
        URL_USED_AT                = l_url_used_at
        WEB_APPLIC_SERVER_URL_ONLY = l_web_applic_server_url_only
      TABLES
        COMPONENTS = l_components
        SIGNATURE  = l_signature
        URIS       = l_uris
      EXCEPTIONS
        ERROR_KPRO      = 1
        INTERNAL_ERROR  = 2
        NOTHING_FOUND   = 3
        NOT_ALLOWED     = 4
        NOT_AUTHORIZED  = 5
        PARAMETER_ERROR = 6
        OTHERS          = 7.
    IF sy-subrc <> 0.
      RAISE EXCEPTION NEW zcx_zdms_error( ).
    ENDIF.

    IF mo_exit IS BOUND.
      mo_exit->after_bds_businessdocument_get_url( CHANGING
        classname = l_classname
        classtype = l_classtype
        client = l_client
        data_provider_url_only = l_data_provider_url_only
        logical_system = l_logical_system
        object_key = l_object_key
        selected_index = l_selected_index
        standard_url_only = l_standard_url_only
        url_lifetime = l_url_lifetime
        url_used_at = l_url_used_at
        web_applic_server_url_only = l_web_applic_server_url_only
        components = l_components
        signature = l_signature
        uris = l_uris ).
    ENDIF.

    components = l_components.
    signature = l_signature.
    uris = l_uris.
  ENDMETHOD.

  METHOD zif_zdms_gos~bds_businessdocument_createf.
    DATA l_classname TYPE BAPIBDS01-CLASSNAME.
    DATA l_classtype TYPE BAPIBDS01-CLASSTYPE.
    DATA l_client TYPE BAPIBDS01-CLIENT.
    DATA l_logical_system TYPE BAPIBDS01-LOG_SYSTEM.
    DATA l_object_key TYPE BAPIBDS01-OBJKEY.
    DATA l_vscan_profile TYPE VSCAN_PROFILE.
    DATA l_object_key TYPE BAPIBDS01-OBJKEY.
    DATA l_files TYPE zif_zdms_types=>tt_bapifiles.
    DATA l_signature TYPE zif_zdms_types=>tt_bapisignat.
    l_classname = classname.
    l_classtype = classtype.
    l_client = client.
    l_logical_system = logical_system.
    l_object_key = object_key.
    l_vscan_profile = vscan_profile.
    l_files = files.
    l_signature = signature.

    IF mo_exit IS BOUND.
      mo_exit->before_bds_businessdocument_createf( CHANGING
        classname = l_classname
        classtype = l_classtype
        client = l_client
        logical_system = l_logical_system
        object_key = l_object_key
        vscan_profile = l_vscan_profile
        object_key = l_object_key
        files = l_files
        signature = l_signature ).
    ENDIF.

    CALL FUNCTION 'BDS_BUSINESSDOCUMENT_CREATEF'
      EXPORTING
        CLASSNAME      = l_classname
        CLASSTYPE      = l_classtype
        CLIENT         = l_client
        LOGICAL_SYSTEM = l_logical_system
        OBJECT_KEY     = l_object_key
        VSCAN_PROFILE  = l_vscan_profile
      IMPORTING
        OBJECT_KEY = l_object_key
      TABLES
        FILES     = l_files
        SIGNATURE = l_signature
      EXCEPTIONS
        ERROR_KPRO      = 1
        INTERNAL_ERROR  = 2
        NOTHING_FOUND   = 3
        NOT_ALLOWED     = 4
        NOT_AUTHORIZED  = 5
        PARAMETER_ERROR = 6
        OTHERS          = 7.
    IF sy-subrc <> 0.
      RAISE EXCEPTION NEW zcx_zdms_error( ).
    ENDIF.

    IF mo_exit IS BOUND.
      mo_exit->after_bds_businessdocument_createf( CHANGING
        classname = l_classname
        classtype = l_classtype
        client = l_client
        logical_system = l_logical_system
        object_key = l_object_key
        vscan_profile = l_vscan_profile
        object_key = l_object_key
        files = l_files
        signature = l_signature ).
    ENDIF.

    object_key = l_object_key.
    files = l_files.
    signature = l_signature.
  ENDMETHOD.

  METHOD zif_zdms_gos~bds_businessdocument_delete.
    DATA l_classname TYPE BAPIBDS01-CLASSNAME.
    DATA l_classtype TYPE BAPIBDS01-CLASSTYPE.
    DATA l_client TYPE BAPIBDS01-CLIENT.
    DATA l_logical_system TYPE BAPIBDS01-LOG_SYSTEM.
    DATA l_object_key TYPE BAPIBDS01-OBJKEY.
    DATA l_x_force_delete TYPE BAPIBDS01-X.
    DATA l_signature TYPE zif_zdms_types=>tt_bapisignat.
    l_classname = classname.
    l_classtype = classtype.
    l_client = client.
    l_logical_system = logical_system.
    l_object_key = object_key.
    l_x_force_delete = x_force_delete.
    l_signature = signature.

    IF mo_exit IS BOUND.
      mo_exit->before_bds_businessdocument_delete( CHANGING
        classname = l_classname
        classtype = l_classtype
        client = l_client
        logical_system = l_logical_system
        object_key = l_object_key
        x_force_delete = l_x_force_delete
        signature = l_signature ).
    ENDIF.

    CALL FUNCTION 'BDS_BUSINESSDOCUMENT_DELETE'
      EXPORTING
        CLASSNAME      = l_classname
        CLASSTYPE      = l_classtype
        CLIENT         = l_client
        LOGICAL_SYSTEM = l_logical_system
        OBJECT_KEY     = l_object_key
        X_FORCE_DELETE = l_x_force_delete
      TABLES
        SIGNATURE = l_signature
      EXCEPTIONS
        ERROR_KPRO      = 1
        INTERNAL_ERROR  = 2
        NOTHING_FOUND   = 3
        NOT_ALLOWED     = 4
        NOT_AUTHORIZED  = 5
        PARAMETER_ERROR = 6
        OTHERS          = 7.
    IF sy-subrc <> 0.
      RAISE EXCEPTION NEW zcx_zdms_error( ).
    ENDIF.

    IF mo_exit IS BOUND.
      mo_exit->after_bds_businessdocument_delete( CHANGING
        classname = l_classname
        classtype = l_classtype
        client = l_client
        logical_system = l_logical_system
        object_key = l_object_key
        x_force_delete = l_x_force_delete
        signature = l_signature ).
    ENDIF.

    signature = l_signature.
  ENDMETHOD.

  METHOD zif_zdms_gos~so_object_insert.
    DATA l_folder_id TYPE SOODK.
    DATA l_object_fl_change TYPE SOFM1.
    DATA l_object_hd_change TYPE SOOD1.
    DATA l_object_type TYPE SOODK-OBJTP.
    DATA l_originator_id TYPE SOUDK.
    DATA l_owner TYPE SOUD-USRNAM.
    DATA l_object_fl_display TYPE SOFM2.
    DATA l_object_hd_display TYPE SOOD2.
    DATA l_object_id TYPE SOODK.
    DATA l_objcont TYPE zif_zdms_types=>tt_soli.
    DATA l_objhead TYPE zif_zdms_types=>tt_soli.
    DATA l_objpara TYPE zif_zdms_types=>tt_selc.
    DATA l_objparb TYPE zif_zdms_types=>tt_soop1.
    l_folder_id = folder_id.
    l_object_fl_change = object_fl_change.
    l_object_hd_change = object_hd_change.
    l_object_type = object_type.
    l_originator_id = originator_id.
    l_owner = owner.
    l_objcont = objcont.
    l_objhead = objhead.
    l_objpara = objpara.
    l_objparb = objparb.

    IF mo_exit IS BOUND.
      mo_exit->before_so_object_insert( CHANGING
        folder_id = l_folder_id
        object_fl_change = l_object_fl_change
        object_hd_change = l_object_hd_change
        object_type = l_object_type
        originator_id = l_originator_id
        owner = l_owner
        object_fl_display = l_object_fl_display
        object_hd_display = l_object_hd_display
        object_id = l_object_id
        objcont = l_objcont
        objhead = l_objhead
        objpara = l_objpara
        objparb = l_objparb ).
    ENDIF.

    CALL FUNCTION 'SO_OBJECT_INSERT'
      EXPORTING
        FOLDER_ID        = l_folder_id
        OBJECT_FL_CHANGE = l_object_fl_change
        OBJECT_HD_CHANGE = l_object_hd_change
        OBJECT_TYPE      = l_object_type
        ORIGINATOR_ID    = l_originator_id
        OWNER            = l_owner
      IMPORTING
        OBJECT_FL_DISPLAY = l_object_fl_display
        OBJECT_HD_DISPLAY = l_object_hd_display
        OBJECT_ID         = l_object_id
      TABLES
        OBJCONT = l_objcont
        OBJHEAD = l_objhead
        OBJPARA = l_objpara
        OBJPARB = l_objparb
      EXCEPTIONS
        ACTIVE_USER_NOT_EXIST      = 1
        COMMUNICATION_FAILURE      = 2
        COMPONENT_NOT_AVAILABLE    = 3
        DL_NAME_EXIST              = 4
        FOLDER_NOT_EXIST           = 5
        FOLDER_NO_AUTHORIZATION    = 6
        OBJECT_TYPE_NOT_EXIST      = 7
        OPERATION_NO_AUTHORIZATION = 8
        OWNER_NOT_EXIST            = 9
        PARAMETER_ERROR            = 10
        SUBSTITUTE_NOT_ACTIVE      = 11
        SUBSTITUTE_NOT_DEFINED     = 12
        SYSTEM_FAILURE             = 13
        X_ERROR                    = 14
        OTHERS                     = 15.
    IF sy-subrc <> 0.
      RAISE EXCEPTION NEW zcx_zdms_error( ).
    ENDIF.

    IF mo_exit IS BOUND.
      mo_exit->after_so_object_insert( CHANGING
        folder_id = l_folder_id
        object_fl_change = l_object_fl_change
        object_hd_change = l_object_hd_change
        object_type = l_object_type
        originator_id = l_originator_id
        owner = l_owner
        object_fl_display = l_object_fl_display
        object_hd_display = l_object_hd_display
        object_id = l_object_id
        objcont = l_objcont
        objhead = l_objhead
        objpara = l_objpara
        objparb = l_objparb ).
    ENDIF.

    object_fl_display = l_object_fl_display.
    object_hd_display = l_object_hd_display.
    object_id = l_object_id.
    objcont = l_objcont.
    objhead = l_objhead.
    objpara = l_objpara.
    objparb = l_objparb.
  ENDMETHOD.

ENDCLASS.
