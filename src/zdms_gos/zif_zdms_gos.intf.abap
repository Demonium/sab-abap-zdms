*"* ZDMS — Generic Object Services (attachments) port. Generated (phase 2).
*"* Each method's signature mirrors the wrapped FM interface.
INTERFACE zif_zdms_gos PUBLIC.

  "! Wraps BDS_GOS_CONNECTIONS_GET.
  METHODS bds_gos_connections_get
    IMPORTING
      !classname TYPE BAPIBDS01-CLASSNAME
      !client TYPE SYST-MANDT OPTIONAL
      !logical_system TYPE BAPIBDS01-LOG_SYSTEM OPTIONAL
      !objkey TYPE SWOTOBJID-OBJKEY
    CHANGING
      !gos_connections TYPE zif_zdms_types=>tt_bdn_con
    RAISING zcx_zdms_error.

  "! Wraps BDS_BUSINESSDOCUMENT_GET_URL.
  METHODS bds_businessdocument_get_url
    IMPORTING
      !classname TYPE BAPIBDS01-CLASSNAME
      !classtype TYPE BAPIBDS01-CLASSTYPE
      !client TYPE BAPIBDS01-CLIENT OPTIONAL
      !data_provider_url_only TYPE SYST-DATAR OPTIONAL
      !logical_system TYPE BAPIBDS01-LOG_SYSTEM OPTIONAL
      !object_key TYPE BAPIBDS01-OBJKEY OPTIONAL
      !selected_index TYPE INT2 OPTIONAL
      !standard_url_only TYPE SYST-DATAR OPTIONAL
      !url_lifetime TYPE BAPIBDS01-URI_LIFE OPTIONAL
      !url_used_at TYPE SDOK_FBURL OPTIONAL
      !web_applic_server_url_only TYPE SYST-DATAR OPTIONAL
    CHANGING
      !components TYPE zif_zdms_types=>tt_bapicompon
      !signature TYPE zif_zdms_types=>tt_bapisignat
      !uris TYPE zif_zdms_types=>tt_bapiuri
    RAISING zcx_zdms_error.

  "! Wraps BDS_BUSINESSDOCUMENT_CREATEF.
  METHODS bds_businessdocument_createf
    IMPORTING
      !classname TYPE BAPIBDS01-CLASSNAME
      !classtype TYPE BAPIBDS01-CLASSTYPE
      !client TYPE BAPIBDS01-CLIENT OPTIONAL
      !logical_system TYPE BAPIBDS01-LOG_SYSTEM OPTIONAL
      !object_key TYPE BAPIBDS01-OBJKEY OPTIONAL
      !vscan_profile TYPE VSCAN_PROFILE OPTIONAL
    EXPORTING
      !object_key TYPE BAPIBDS01-OBJKEY
    CHANGING
      !files TYPE zif_zdms_types=>tt_bapifiles
      !signature TYPE zif_zdms_types=>tt_bapisignat
    RAISING zcx_zdms_error.

  "! Wraps BDS_BUSINESSDOCUMENT_DELETE.
  METHODS bds_businessdocument_delete
    IMPORTING
      !classname TYPE BAPIBDS01-CLASSNAME
      !classtype TYPE BAPIBDS01-CLASSTYPE
      !client TYPE BAPIBDS01-CLIENT OPTIONAL
      !logical_system TYPE BAPIBDS01-LOG_SYSTEM OPTIONAL
      !object_key TYPE BAPIBDS01-OBJKEY OPTIONAL
      !x_force_delete TYPE BAPIBDS01-X OPTIONAL
    CHANGING
      !signature TYPE zif_zdms_types=>tt_bapisignat
    RAISING zcx_zdms_error.

  "! Wraps SO_OBJECT_INSERT.
  METHODS so_object_insert
    IMPORTING
      !folder_id TYPE SOODK
      !object_fl_change TYPE SOFM1 OPTIONAL
      !object_hd_change TYPE SOOD1 OPTIONAL
      !object_type TYPE SOODK-OBJTP
      !originator_id TYPE SOUDK OPTIONAL
      !owner TYPE SOUD-USRNAM OPTIONAL
    EXPORTING
      !object_fl_display TYPE SOFM2
      !object_hd_display TYPE SOOD2
      !object_id TYPE SOODK
    CHANGING
      !objcont TYPE zif_zdms_types=>tt_soli
      !objhead TYPE zif_zdms_types=>tt_soli
      !objpara TYPE zif_zdms_types=>tt_selc
      !objparb TYPE zif_zdms_types=>tt_soop1
    RAISING zcx_zdms_error.

ENDINTERFACE.
