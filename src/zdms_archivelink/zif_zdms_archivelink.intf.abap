*"* ZDMS — ArchiveLink port. Generated (phase 2).
*"* Each method's signature mirrors the wrapped FM interface.
INTERFACE zif_zdms_archivelink PUBLIC.

  "! Wraps ARCHIVOBJECT_GET_TABLE.
  METHODS archivobject_get_table
    IMPORTING
      !all_components TYPE TOAOM-AR_STATUS OPTIONAL
      !archiv_doc_id TYPE SAPB-SAPADOKID
      !archiv_id TYPE TOAAR-ARCHIV_ID
      !compid TYPE HTTP_API-COMPID OPTIONAL
      !document_type TYPE TOADD-DOC_TYPE
      !signature TYPE TOAOM-AR_STATUS OPTIONAL
    EXPORTING
      !binlength TYPE SAPB-LENGTH
      !length TYPE SAPB-LENGTH
    CHANGING
      !archivobject TYPE zif_zdms_types=>tt_docs
      !binarchivobject TYPE zif_zdms_types=>tt_tbl1024
    RAISING zcx_zdms_error.

  "! Wraps ARCHIVOBJECT_DISPLAY.
  METHODS archivobject_display
    IMPORTING
      !archiv_doc_id TYPE SAPB-SAPADOKID OPTIONAL
      !archiv_doc_index TYPE SAPB-SAPADOKID OPTIONAL
      !archiv_id TYPE TOAAR-ARCHIV_ID OPTIONAL
      !ar_object TYPE TOAV0-AR_OBJECT OPTIONAL
      !dalength TYPE TOADL-DATALENGTH OPTIONAL
      !doc_type TYPE TOAOM-DOC_TYPE OPTIONAL
      !eof TYPE string OPTIONAL
      !language TYPE string OPTIONAL
      !multiple TYPE string OPTIONAL
      !noget TYPE string OPTIONAL
      !objecttype TYPE TOAV0-SAP_OBJECT OPTIONAL
      !object_id TYPE TOAV0-OBJECT_ID OPTIONAL
      !pathoffile TYPE string OPTIONAL
      !pfstatus TYPE SYST-PFKEY OPTIONAL
      !positioninalffile TYPE string OPTIONAL
      !report TYPE RS38M-PROGRAMM OPTIONAL
      !sign TYPE SAPB-SAPBZZ OPTIONAL
      !window_id TYPE SAPB-SAPWINID OPTIONAL
      !window_title TYPE SAPB-SAPWINTITL OPTIONAL
    EXPORTING
      !returncode TYPE string
    CHANGING
      !dispdocs TYPE zif_zdms_types=>tt_toadi
    RAISING zcx_zdms_error.

  "! Wraps ARCHIV_GET_CONNECTIONS.
  METHODS archiv_get_connections
    IMPORTING
      !archiv_id TYPE TOAV0-ARCHIV_ID OPTIONAL
      !arc_doc_id TYPE TOAV0-ARC_DOC_ID OPTIONAL
      !client TYPE SYST-MANDT OPTIONAL
      !del_date TYPE TOAV0-DEL_DATE OPTIONAL
      !documentclass TYPE TOADD-DOC_TYPE OPTIONAL
      !documenttype TYPE TOAV0-AR_OBJECT OPTIONAL
      !from_ar_date TYPE TOAV0-AR_DATE OPTIONAL
      !limit TYPE TOACU-ANZHITLIST OPTIONAL
      !limited TYPE TOAOM-AR_STATUS OPTIONAL
      !objecttype TYPE TOAV0-SAP_OBJECT OPTIONAL
      !object_id TYPE TOAV0-OBJECT_ID OPTIONAL
      !until_ar_date TYPE TOAV0-AR_DATE OPTIONAL
    EXPORTING
      !count TYPE SYST-INDEX
      !reducedbyauthority TYPE SAESTATUS
      !reducedbylimit TYPE SAESTATUS
    CHANGING
      !connections TYPE zif_zdms_types=>tt_toav0
      !file_attributes TYPE zif_zdms_types=>tt_toaat
      !parameter TYPE zif_zdms_types=>tt_toarange_d
    RAISING zcx_zdms_error.

  "! Wraps ARCHIVOBJECT_CREATE_TABLE.
  METHODS archivobject_create_table
    IMPORTING
      !archiv_id TYPE TOAAR-ARCHIV_ID
      !arc_doc_id TYPE TOAV0-ARC_DOC_ID OPTIONAL
      !compid TYPE HTTP_API-COMPID OPTIONAL
      !document_type TYPE TOADD-DOC_TYPE
      !length TYPE SAPB-LENGTH OPTIONAL
      !signature TYPE TOAOM-AR_STATUS OPTIONAL
      !vscan_profile TYPE VSCAN_PROFILE OPTIONAL
    EXPORTING
      !archiv_doc_id TYPE SAPB-SAPADOKID
    CHANGING
      !archivobject TYPE zif_zdms_types=>tt_docs
      !binarchivobject TYPE zif_zdms_types=>tt_tbl1024
      !components TYPE zif_zdms_types=>tt_http_comp
    RAISING zcx_zdms_error.

  "! Wraps ARCHIVOBJECT_CREATE_FILE.
  METHODS archivobject_create_file
    IMPORTING
      !archiv_id TYPE TOAAR-ARCHIV_ID
      !document_type TYPE TOADD-DOC_TYPE
      !path TYPE SAPB-SAPPFAD
      !vscan_profile TYPE VSCAN_PROFILE OPTIONAL
    EXPORTING
      !archiv_doc_id TYPE SAPB-SAPADOKID
    RAISING zcx_zdms_error.

  "! Wraps ARCHIVOBJECT_DELETE.
  METHODS archivobject_delete
    IMPORTING
      !archiv_doc_id TYPE SAPB-SAPADOKID
      !archiv_id TYPE TOAAR-ARCHIV_ID
      !ar_date TYPE C OPTIONAL
      !ar_object TYPE C OPTIONAL
      !compid TYPE HTTP_API-COMPID OPTIONAL
      !del_date TYPE C OPTIONAL
      !doc_type TYPE TOADV-DOC_TYPE OPTIONAL
      !object_id TYPE C OPTIONAL
      !sap_object TYPE C OPTIONAL
      !sign TYPE SAPB-SAPBZZ OPTIONAL
    RAISING zcx_zdms_error.

  "! Wraps ARCHIV_CONNECTION_INSERT.
  METHODS archiv_connection_insert
    IMPORTING
      !archiv_id TYPE TOAV0-ARCHIV_ID OPTIONAL
      !arc_doc_id TYPE TOAV0-ARC_DOC_ID
      !ar_date TYPE TOAV0-AR_DATE OPTIONAL
      !ar_object TYPE TOAOM-AR_OBJECT
      !barcode TYPE TOAV0-ARC_DOC_ID OPTIONAL
      !creator TYPE TOAAT-CREATOR OPTIONAL
      !del_date TYPE TOAV0-DEL_DATE OPTIONAL
      !descr TYPE TOAAT-DESCR OPTIONAL
      !doc_type TYPE TOADV-DOC_TYPE OPTIONAL
      !filename TYPE TOAAT-FILENAME OPTIONAL
      !mandant TYPE TOA_ARCAS-MANDANT OPTIONAL
      !object_id TYPE SAPB-SAPOBJID
      !sap_object TYPE TOAOM-SAP_OBJECT
    RAISING zcx_zdms_error.

ENDINTERFACE.
