*"* ZDMS — Generic Object Services (attachments) BAdI-style exit. Generated (phase 2).
*"* Implement + inject into zcl_zdms_gos constructor to run custom
*"* logic before/after each FM call (enrich inputs, post-process outputs).
INTERFACE zif_zdms_gos_exit PUBLIC.

  METHODS before_bds_gos_connections_get
    CHANGING
      !classname TYPE BAPIBDS01-CLASSNAME
      !client TYPE SYST-MANDT
      !logical_system TYPE BAPIBDS01-LOG_SYSTEM
      !objkey TYPE SWOTOBJID-OBJKEY
      !gos_connections TYPE zif_zdms_types=>tt_bdn_con.
  METHODS after_bds_gos_connections_get
    CHANGING
      !classname TYPE BAPIBDS01-CLASSNAME
      !client TYPE SYST-MANDT
      !logical_system TYPE BAPIBDS01-LOG_SYSTEM
      !objkey TYPE SWOTOBJID-OBJKEY
      !gos_connections TYPE zif_zdms_types=>tt_bdn_con.

  METHODS before_bds_businessdocument_get_url
    CHANGING
      !classname TYPE BAPIBDS01-CLASSNAME
      !classtype TYPE BAPIBDS01-CLASSTYPE
      !client TYPE BAPIBDS01-CLIENT
      !data_provider_url_only TYPE SYST-DATAR
      !logical_system TYPE BAPIBDS01-LOG_SYSTEM
      !object_key TYPE BAPIBDS01-OBJKEY
      !selected_index TYPE INT2
      !standard_url_only TYPE SYST-DATAR
      !url_lifetime TYPE BAPIBDS01-URI_LIFE
      !url_used_at TYPE SDOK_FBURL
      !web_applic_server_url_only TYPE SYST-DATAR
      !components TYPE zif_zdms_types=>tt_bapicompon
      !signature TYPE zif_zdms_types=>tt_bapisignat
      !uris TYPE zif_zdms_types=>tt_bapiuri.
  METHODS after_bds_businessdocument_get_url
    CHANGING
      !classname TYPE BAPIBDS01-CLASSNAME
      !classtype TYPE BAPIBDS01-CLASSTYPE
      !client TYPE BAPIBDS01-CLIENT
      !data_provider_url_only TYPE SYST-DATAR
      !logical_system TYPE BAPIBDS01-LOG_SYSTEM
      !object_key TYPE BAPIBDS01-OBJKEY
      !selected_index TYPE INT2
      !standard_url_only TYPE SYST-DATAR
      !url_lifetime TYPE BAPIBDS01-URI_LIFE
      !url_used_at TYPE SDOK_FBURL
      !web_applic_server_url_only TYPE SYST-DATAR
      !components TYPE zif_zdms_types=>tt_bapicompon
      !signature TYPE zif_zdms_types=>tt_bapisignat
      !uris TYPE zif_zdms_types=>tt_bapiuri.

  METHODS before_bds_businessdocument_createf
    CHANGING
      !classname TYPE BAPIBDS01-CLASSNAME
      !classtype TYPE BAPIBDS01-CLASSTYPE
      !client TYPE BAPIBDS01-CLIENT
      !logical_system TYPE BAPIBDS01-LOG_SYSTEM
      !object_key TYPE BAPIBDS01-OBJKEY
      !vscan_profile TYPE VSCAN_PROFILE
      !object_key TYPE BAPIBDS01-OBJKEY
      !files TYPE zif_zdms_types=>tt_bapifiles
      !signature TYPE zif_zdms_types=>tt_bapisignat.
  METHODS after_bds_businessdocument_createf
    CHANGING
      !classname TYPE BAPIBDS01-CLASSNAME
      !classtype TYPE BAPIBDS01-CLASSTYPE
      !client TYPE BAPIBDS01-CLIENT
      !logical_system TYPE BAPIBDS01-LOG_SYSTEM
      !object_key TYPE BAPIBDS01-OBJKEY
      !vscan_profile TYPE VSCAN_PROFILE
      !object_key TYPE BAPIBDS01-OBJKEY
      !files TYPE zif_zdms_types=>tt_bapifiles
      !signature TYPE zif_zdms_types=>tt_bapisignat.

  METHODS before_bds_businessdocument_delete
    CHANGING
      !classname TYPE BAPIBDS01-CLASSNAME
      !classtype TYPE BAPIBDS01-CLASSTYPE
      !client TYPE BAPIBDS01-CLIENT
      !logical_system TYPE BAPIBDS01-LOG_SYSTEM
      !object_key TYPE BAPIBDS01-OBJKEY
      !x_force_delete TYPE BAPIBDS01-X
      !signature TYPE zif_zdms_types=>tt_bapisignat.
  METHODS after_bds_businessdocument_delete
    CHANGING
      !classname TYPE BAPIBDS01-CLASSNAME
      !classtype TYPE BAPIBDS01-CLASSTYPE
      !client TYPE BAPIBDS01-CLIENT
      !logical_system TYPE BAPIBDS01-LOG_SYSTEM
      !object_key TYPE BAPIBDS01-OBJKEY
      !x_force_delete TYPE BAPIBDS01-X
      !signature TYPE zif_zdms_types=>tt_bapisignat.

  METHODS before_so_object_insert
    CHANGING
      !folder_id TYPE SOODK
      !object_fl_change TYPE SOFM1
      !object_hd_change TYPE SOOD1
      !object_type TYPE SOODK-OBJTP
      !originator_id TYPE SOUDK
      !owner TYPE SOUD-USRNAM
      !object_fl_display TYPE SOFM2
      !object_hd_display TYPE SOOD2
      !object_id TYPE SOODK
      !objcont TYPE zif_zdms_types=>tt_soli
      !objhead TYPE zif_zdms_types=>tt_soli
      !objpara TYPE zif_zdms_types=>tt_selc
      !objparb TYPE zif_zdms_types=>tt_soop1.
  METHODS after_so_object_insert
    CHANGING
      !folder_id TYPE SOODK
      !object_fl_change TYPE SOFM1
      !object_hd_change TYPE SOOD1
      !object_type TYPE SOODK-OBJTP
      !originator_id TYPE SOUDK
      !owner TYPE SOUD-USRNAM
      !object_fl_display TYPE SOFM2
      !object_hd_display TYPE SOOD2
      !object_id TYPE SOODK
      !objcont TYPE zif_zdms_types=>tt_soli
      !objhead TYPE zif_zdms_types=>tt_soli
      !objpara TYPE zif_zdms_types=>tt_selc
      !objparb TYPE zif_zdms_types=>tt_soop1.

ENDINTERFACE.
