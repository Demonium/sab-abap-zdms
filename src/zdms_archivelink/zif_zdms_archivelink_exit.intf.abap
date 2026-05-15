*"* ZDMS — ArchiveLink BAdI-style exit. Generated (phase 2).
*"* Implement + inject into zcl_zdms_archivelink constructor to run custom
*"* logic before/after each FM call (enrich inputs, post-process outputs).
INTERFACE zif_zdms_archivelink_exit PUBLIC.

  METHODS before_archivobject_get_table
    CHANGING
      !all_components TYPE TOAOM-AR_STATUS
      !archiv_doc_id TYPE SAPB-SAPADOKID
      !archiv_id TYPE TOAAR-ARCHIV_ID
      !compid TYPE HTTP_API-COMPID
      !document_type TYPE TOADD-DOC_TYPE
      !signature TYPE TOAOM-AR_STATUS
      !binlength TYPE SAPB-LENGTH
      !length TYPE SAPB-LENGTH
      !archivobject TYPE zif_zdms_types=>tt_docs
      !binarchivobject TYPE zif_zdms_types=>tt_tbl1024.
  METHODS after_archivobject_get_table
    CHANGING
      !all_components TYPE TOAOM-AR_STATUS
      !archiv_doc_id TYPE SAPB-SAPADOKID
      !archiv_id TYPE TOAAR-ARCHIV_ID
      !compid TYPE HTTP_API-COMPID
      !document_type TYPE TOADD-DOC_TYPE
      !signature TYPE TOAOM-AR_STATUS
      !binlength TYPE SAPB-LENGTH
      !length TYPE SAPB-LENGTH
      !archivobject TYPE zif_zdms_types=>tt_docs
      !binarchivobject TYPE zif_zdms_types=>tt_tbl1024.

  METHODS before_archivobject_display
    CHANGING
      !archiv_doc_id TYPE SAPB-SAPADOKID
      !archiv_doc_index TYPE SAPB-SAPADOKID
      !archiv_id TYPE TOAAR-ARCHIV_ID
      !ar_object TYPE TOAV0-AR_OBJECT
      !dalength TYPE TOADL-DATALENGTH
      !doc_type TYPE TOAOM-DOC_TYPE
      !eof TYPE string
      !language TYPE string
      !multiple TYPE string
      !noget TYPE string
      !objecttype TYPE TOAV0-SAP_OBJECT
      !object_id TYPE TOAV0-OBJECT_ID
      !pathoffile TYPE string
      !pfstatus TYPE SYST-PFKEY
      !positioninalffile TYPE string
      !report TYPE RS38M-PROGRAMM
      !sign TYPE SAPB-SAPBZZ
      !window_id TYPE SAPB-SAPWINID
      !window_title TYPE SAPB-SAPWINTITL
      !returncode TYPE string
      !dispdocs TYPE zif_zdms_types=>tt_toadi.
  METHODS after_archivobject_display
    CHANGING
      !archiv_doc_id TYPE SAPB-SAPADOKID
      !archiv_doc_index TYPE SAPB-SAPADOKID
      !archiv_id TYPE TOAAR-ARCHIV_ID
      !ar_object TYPE TOAV0-AR_OBJECT
      !dalength TYPE TOADL-DATALENGTH
      !doc_type TYPE TOAOM-DOC_TYPE
      !eof TYPE string
      !language TYPE string
      !multiple TYPE string
      !noget TYPE string
      !objecttype TYPE TOAV0-SAP_OBJECT
      !object_id TYPE TOAV0-OBJECT_ID
      !pathoffile TYPE string
      !pfstatus TYPE SYST-PFKEY
      !positioninalffile TYPE string
      !report TYPE RS38M-PROGRAMM
      !sign TYPE SAPB-SAPBZZ
      !window_id TYPE SAPB-SAPWINID
      !window_title TYPE SAPB-SAPWINTITL
      !returncode TYPE string
      !dispdocs TYPE zif_zdms_types=>tt_toadi.

  METHODS before_archiv_get_connections
    CHANGING
      !archiv_id TYPE TOAV0-ARCHIV_ID
      !arc_doc_id TYPE TOAV0-ARC_DOC_ID
      !client TYPE SYST-MANDT
      !del_date TYPE TOAV0-DEL_DATE
      !documentclass TYPE TOADD-DOC_TYPE
      !documenttype TYPE TOAV0-AR_OBJECT
      !from_ar_date TYPE TOAV0-AR_DATE
      !limit TYPE TOACU-ANZHITLIST
      !limited TYPE TOAOM-AR_STATUS
      !objecttype TYPE TOAV0-SAP_OBJECT
      !object_id TYPE TOAV0-OBJECT_ID
      !until_ar_date TYPE TOAV0-AR_DATE
      !count TYPE SYST-INDEX
      !reducedbyauthority TYPE SAESTATUS
      !reducedbylimit TYPE SAESTATUS
      !connections TYPE zif_zdms_types=>tt_toav0
      !file_attributes TYPE zif_zdms_types=>tt_toaat
      !parameter TYPE zif_zdms_types=>tt_toarange_d.
  METHODS after_archiv_get_connections
    CHANGING
      !archiv_id TYPE TOAV0-ARCHIV_ID
      !arc_doc_id TYPE TOAV0-ARC_DOC_ID
      !client TYPE SYST-MANDT
      !del_date TYPE TOAV0-DEL_DATE
      !documentclass TYPE TOADD-DOC_TYPE
      !documenttype TYPE TOAV0-AR_OBJECT
      !from_ar_date TYPE TOAV0-AR_DATE
      !limit TYPE TOACU-ANZHITLIST
      !limited TYPE TOAOM-AR_STATUS
      !objecttype TYPE TOAV0-SAP_OBJECT
      !object_id TYPE TOAV0-OBJECT_ID
      !until_ar_date TYPE TOAV0-AR_DATE
      !count TYPE SYST-INDEX
      !reducedbyauthority TYPE SAESTATUS
      !reducedbylimit TYPE SAESTATUS
      !connections TYPE zif_zdms_types=>tt_toav0
      !file_attributes TYPE zif_zdms_types=>tt_toaat
      !parameter TYPE zif_zdms_types=>tt_toarange_d.

  METHODS before_archivobject_create_table
    CHANGING
      !archiv_id TYPE TOAAR-ARCHIV_ID
      !arc_doc_id TYPE TOAV0-ARC_DOC_ID
      !compid TYPE HTTP_API-COMPID
      !document_type TYPE TOADD-DOC_TYPE
      !length TYPE SAPB-LENGTH
      !signature TYPE TOAOM-AR_STATUS
      !vscan_profile TYPE VSCAN_PROFILE
      !archiv_doc_id TYPE SAPB-SAPADOKID
      !archivobject TYPE zif_zdms_types=>tt_docs
      !binarchivobject TYPE zif_zdms_types=>tt_tbl1024
      !components TYPE zif_zdms_types=>tt_http_comp.
  METHODS after_archivobject_create_table
    CHANGING
      !archiv_id TYPE TOAAR-ARCHIV_ID
      !arc_doc_id TYPE TOAV0-ARC_DOC_ID
      !compid TYPE HTTP_API-COMPID
      !document_type TYPE TOADD-DOC_TYPE
      !length TYPE SAPB-LENGTH
      !signature TYPE TOAOM-AR_STATUS
      !vscan_profile TYPE VSCAN_PROFILE
      !archiv_doc_id TYPE SAPB-SAPADOKID
      !archivobject TYPE zif_zdms_types=>tt_docs
      !binarchivobject TYPE zif_zdms_types=>tt_tbl1024
      !components TYPE zif_zdms_types=>tt_http_comp.

  METHODS before_archivobject_create_file
    CHANGING
      !archiv_id TYPE TOAAR-ARCHIV_ID
      !document_type TYPE TOADD-DOC_TYPE
      !path TYPE SAPB-SAPPFAD
      !vscan_profile TYPE VSCAN_PROFILE
      !archiv_doc_id TYPE SAPB-SAPADOKID.
  METHODS after_archivobject_create_file
    CHANGING
      !archiv_id TYPE TOAAR-ARCHIV_ID
      !document_type TYPE TOADD-DOC_TYPE
      !path TYPE SAPB-SAPPFAD
      !vscan_profile TYPE VSCAN_PROFILE
      !archiv_doc_id TYPE SAPB-SAPADOKID.

  METHODS before_archivobject_delete
    CHANGING
      !archiv_doc_id TYPE SAPB-SAPADOKID
      !archiv_id TYPE TOAAR-ARCHIV_ID
      !ar_date TYPE C
      !ar_object TYPE C
      !compid TYPE HTTP_API-COMPID
      !del_date TYPE C
      !doc_type TYPE TOADV-DOC_TYPE
      !object_id TYPE C
      !sap_object TYPE C
      !sign TYPE SAPB-SAPBZZ.
  METHODS after_archivobject_delete
    CHANGING
      !archiv_doc_id TYPE SAPB-SAPADOKID
      !archiv_id TYPE TOAAR-ARCHIV_ID
      !ar_date TYPE C
      !ar_object TYPE C
      !compid TYPE HTTP_API-COMPID
      !del_date TYPE C
      !doc_type TYPE TOADV-DOC_TYPE
      !object_id TYPE C
      !sap_object TYPE C
      !sign TYPE SAPB-SAPBZZ.

  METHODS before_archiv_connection_insert
    CHANGING
      !archiv_id TYPE TOAV0-ARCHIV_ID
      !arc_doc_id TYPE TOAV0-ARC_DOC_ID
      !ar_date TYPE TOAV0-AR_DATE
      !ar_object TYPE TOAOM-AR_OBJECT
      !barcode TYPE TOAV0-ARC_DOC_ID
      !creator TYPE TOAAT-CREATOR
      !del_date TYPE TOAV0-DEL_DATE
      !descr TYPE TOAAT-DESCR
      !doc_type TYPE TOADV-DOC_TYPE
      !filename TYPE TOAAT-FILENAME
      !mandant TYPE TOA_ARCAS-MANDANT
      !object_id TYPE SAPB-SAPOBJID
      !sap_object TYPE TOAOM-SAP_OBJECT.
  METHODS after_archiv_connection_insert
    CHANGING
      !archiv_id TYPE TOAV0-ARCHIV_ID
      !arc_doc_id TYPE TOAV0-ARC_DOC_ID
      !ar_date TYPE TOAV0-AR_DATE
      !ar_object TYPE TOAOM-AR_OBJECT
      !barcode TYPE TOAV0-ARC_DOC_ID
      !creator TYPE TOAAT-CREATOR
      !del_date TYPE TOAV0-DEL_DATE
      !descr TYPE TOAAT-DESCR
      !doc_type TYPE TOADV-DOC_TYPE
      !filename TYPE TOAAT-FILENAME
      !mandant TYPE TOA_ARCAS-MANDANT
      !object_id TYPE SAPB-SAPOBJID
      !sap_object TYPE TOAOM-SAP_OBJECT.

ENDINTERFACE.
