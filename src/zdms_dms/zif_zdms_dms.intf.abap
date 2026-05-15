*"* ZDMS — Document Management System (BUS2058) port. Generated (phase 2).
*"* Each method's signature mirrors the wrapped FM interface.
INTERFACE zif_zdms_dms PUBLIC.

  "! Wraps BAPI_DOCUMENT_GETDETAIL2.
  METHODS document_getdetail2
    IMPORTING
      !documentnumber TYPE BAPI_DOC_AUX-DOCNUMBER
      !documentpart TYPE BAPI_DOC_AUX-DOCPART
      !documenttype TYPE BAPI_DOC_AUX-DOCTYPE
      !documentversion TYPE BAPI_DOC_AUX-DOCVERSION
      !getactivefiles TYPE BAPI_DOC_AUX-FLAG OPTIONAL
      !getclassification TYPE BAPI_DOC_AUX-FLAG OPTIONAL
      !getcomponents TYPE BAPI_DOC_AUX-FLAG OPTIONAL
      !getdocdescriptions TYPE BAPI_DOC_AUX-FLAG OPTIONAL
      !getdocfiles TYPE BAPI_DOC_AUX-FLAG OPTIONAL
      !getlongtexts TYPE BAPI_DOC_AUX-FLAG OPTIONAL
      !getobjectlinks TYPE BAPI_DOC_AUX-FLAG OPTIONAL
      !getstatuslog TYPE BAPI_DOC_AUX-FLAG OPTIONAL
      !getstructure TYPE BAPI_DOC_AUX-FLAG OPTIONAL
      !getwhereused TYPE BAPI_DOC_AUX-FLAG OPTIONAL
      !hostname TYPE BAPI_DOC_AUX-HOSTNAME OPTIONAL
      !inherited TYPE BAPI_DOC_AUX-FLAG OPTIONAL
      !pf_bapi_call TYPE MCDOK-ACTION OPTIONAL
    EXPORTING
      !documentdata TYPE BAPI_DOC_DRAW2
      !return TYPE BAPIRET2
    CHANGING
      !characteristicvalues TYPE zif_zdms_types=>tt_bapi_characteristic_values
      !classallocations TYPE zif_zdms_types=>tt_bapi_class_allocation
      !components TYPE zif_zdms_types=>tt_bapi_doc_comp
      !documentdescriptions TYPE zif_zdms_types=>tt_bapi_doc_drat
      !documentfiles TYPE zif_zdms_types=>tt_bapi_doc_files2
      !documentstructure TYPE zif_zdms_types=>tt_bapi_doc_structure
      !longtexts TYPE zif_zdms_types=>tt_bapi_doc_text
      !objectlinks TYPE zif_zdms_types=>tt_bapi_doc_drad
      !statuslog TYPE zif_zdms_types=>tt_bapi_doc_drap
      !whereusedlist TYPE zif_zdms_types=>tt_bapi_doc_structure
    RAISING zcx_zdms_error.

  "! Wraps BAPI_DOCUMENT_GETLIST2.
  METHODS document_getlist2
    IMPORTING
      !classno TYPE BAPI1003_KEY-CLASSNUM OPTIONAL
      !classtype TYPE BAPI1003_KEY-CLASSTYPE OPTIONAL
      !folder_key TYPE BAPI_DOC_KEYS OPTIONAL
      !fulltext_active TYPE SYST-DATAR OPTIONAL
      !fulltext_and TYPE MCDOK-IDX_EXPR_OR OPTIONAL
      !fulltext_or TYPE MCDOK-IDX_EXPR_OR OPTIONAL
      !fulltext_searchstring TYPE DMS_KPRO_IDX01-VALUE OPTIONAL
      !fulltext_searchtype TYPE MCDOK-IDX_SEARCH_TYPE OPTIONAL
      !getclassification TYPE BAPI_DOC_AUX-FLAG OPTIONAL
      !getcomponents TYPE BAPI_DOC_AUX-FLAG OPTIONAL
      !getdocdata TYPE BAPI_DOC_AUX-FLAG OPTIONAL
      !getdocdescriptions TYPE BAPI_DOC_AUX-FLAG OPTIONAL
      !getdocfiles TYPE BAPI_DOC_AUX-FLAG OPTIONAL
      !getlongtexts TYPE BAPI_DOC_AUX-FLAG OPTIONAL
      !getobjectlinks TYPE BAPI_DOC_AUX-FLAG OPTIONAL
      !getstatuslog TYPE BAPI_DOC_AUX-FLAG OPTIONAL
      !getstructures TYPE BAPI_DOC_AUX-FLAG OPTIONAL
      !getwhereused TYPE BAPI_DOC_AUX-FLAG OPTIONAL
      !get_fulltext_active TYPE SYST-DATAR OPTIONAL
      !language TYPE BAPI_DOC_DRAT-LANGUAGE OPTIONAL
      !language_iso TYPE BAPI_DOC_DRAT-LANGUAGE_ISO OPTIONAL
      !latest TYPE BAPI_DOC_AUX-FLAG OPTIONAL
      !latestreleased TYPE BAPI_DOC_AUX-FLAG OPTIONAL
      !maxrows TYPE BAPI_DOC_AUX-MAXROWS OPTIONAL
      !select_documentdata TYPE BAPI_DOC_DRAW2 OPTIONAL
      !status_enddate TYPE SYST-DATUM OPTIONAL
      !status_startdate TYPE SYST-DATUM OPTIONAL
    EXPORTING
      !e_fulltext_active TYPE SYST-DATAR
      !foundrows TYPE BAPI_DOC_AUX-MAXROWS
      !return TYPE BAPIRET2
    CHANGING
      !alloclist TYPE zif_zdms_types=>tt_bapi1003_alloc_list2
      !all_returns TYPE zif_zdms_types=>tt_bapiret2
      !characteristicvalues TYPE zif_zdms_types=>tt_bapi_char_values_keys
      !classallocations TYPE zif_zdms_types=>tt_bapi_class_allocation_keys
      !classnumrange TYPE zif_zdms_types=>tt_bapi1003_class_num_range
      !class_selection TYPE zif_zdms_types=>tt_dmscls_simple_selection
      !components TYPE zif_zdms_types=>tt_bapi_doc_comp_keys
      !docnumberselection TYPE zif_zdms_types=>tt_bapi_doc_selnr
      !documentdata TYPE zif_zdms_types=>tt_bapi_doc_draw2
      !documentdescriptions TYPE zif_zdms_types=>tt_bapi_doc_drat_keys
      !documentfiles TYPE zif_zdms_types=>tt_bapi_doc_files2_keys
      !documentstructures TYPE zif_zdms_types=>tt_bapi_doc_structure_keys
      !longtexts TYPE zif_zdms_types=>tt_bapi_doc_text_keys
      !objectlinks TYPE zif_zdms_types=>tt_bapi_doc_drad_keys
      !objlinkselection TYPE zif_zdms_types=>tt_seldrad
      !statuslog TYPE zif_zdms_types=>tt_bapi_doc_drap_keys
      !whereusedlists TYPE zif_zdms_types=>tt_bapi_doc_structure_keys
    RAISING zcx_zdms_error.

  "! Wraps BAPI_DOCUMENT_CREATE2.
  METHODS document_create2
    IMPORTING
      !cad_mode TYPE CSDATA-XFELD OPTIONAL
      !defaultclass TYPE BAPI_DOC_AUX-FLAG OPTIONAL
      !docbomchangenumber TYPE BAPI_DOC_DRAW2-ECNUMBER OPTIONAL
      !docbomrevisionlevel TYPE BAPI_DOC_DRAW2-REVLEVEL OPTIONAL
      !docbomvalidfrom TYPE BAPI_DOC_DRAW2-VALIDFROMDATE OPTIONAL
      !documentdata TYPE BAPI_DOC_DRAW2
      !hostname TYPE BAPI_DOC_AUX-HOSTNAME OPTIONAL
      !pf_ftp_dest TYPE RFCDES-RFCDEST OPTIONAL
      !pf_http_dest TYPE RFCDES-RFCDEST OPTIONAL
    EXPORTING
      !documentnumber TYPE BAPI_DOC_AUX-DOCNUMBER
      !documentpart TYPE BAPI_DOC_AUX-DOCPART
      !documenttype TYPE BAPI_DOC_AUX-DOCTYPE
      !documentversion TYPE BAPI_DOC_AUX-DOCVERSION
      !return TYPE BAPIRET2
    CHANGING
      !characteristicvalues TYPE zif_zdms_types=>tt_bapi_characteristic_values
      !classallocations TYPE zif_zdms_types=>tt_bapi_class_allocation
      !components TYPE zif_zdms_types=>tt_bapi_doc_comp
      !documentdescriptions TYPE zif_zdms_types=>tt_bapi_doc_drat
      !documentfiles TYPE zif_zdms_types=>tt_bapi_doc_files2
      !documentstructure TYPE zif_zdms_types=>tt_bapi_doc_structure
      !longtexts TYPE zif_zdms_types=>tt_bapi_doc_text
      !objectlinks TYPE zif_zdms_types=>tt_bapi_doc_drad
    RAISING zcx_zdms_error.

  "! Wraps BAPI_DOCUMENT_CHECKIN2.
  METHODS document_checkin2
    IMPORTING
      !aennr TYPE BAPI_DOC_DRAW2-ECNUMBER OPTIONAL
      !documentnumber TYPE BAPI_DOC_AUX-DOCNUMBER
      !documentpart TYPE BAPI_DOC_AUX-DOCPART
      !documenttype TYPE BAPI_DOC_AUX-DOCTYPE
      !documentversion TYPE BAPI_DOC_AUX-DOCVERSION
      !hostname TYPE BAPI_DOC_AUX-HOSTNAME OPTIONAL
      !pf_ftp_dest TYPE RFCDES-RFCDEST OPTIONAL
      !pf_http_dest TYPE RFCDES-RFCDEST OPTIONAL
      !revlevel TYPE BAPI_DOC_DRAW2-REVLEVEL OPTIONAL
      !statusextern TYPE BAPI_DOC_DRAW-STATUSEXTERN OPTIONAL
      !statusintern TYPE BAPI_DOC_DRAW-STATUSINTERN OPTIONAL
      !statuslog TYPE BAPI_DOC_DRAW-STATUSLOG OPTIONAL
    EXPORTING
      !return TYPE BAPIRET2
    CHANGING
      !components TYPE zif_zdms_types=>tt_bapi_doc_comp
      !documentfiles TYPE zif_zdms_types=>tt_bapi_doc_files2
      !documentstructure TYPE zif_zdms_types=>tt_bapi_doc_structure
    RAISING zcx_zdms_error.

  "! Wraps BAPI_DOCUMENT_CHECKOUTVIEW2.
  METHODS document_checkoutview2
    IMPORTING
      !docbomchangenumber TYPE BAPI_DOC_DRAW2-ECNUMBER OPTIONAL
      !docbomrevisionlevel TYPE BAPI_DOC_DRAW2-REVLEVEL OPTIONAL
      !docbomvalidfrom TYPE BAPI_DOC_DRAW2-VALIDFROMDATE OPTIONAL
      !documentfile TYPE BAPI_DOC_FILES2
      !documentnumber TYPE BAPI_DOC_AUX-DOCNUMBER
      !documentpart TYPE BAPI_DOC_AUX-DOCPART
      !documenttype TYPE BAPI_DOC_AUX-DOCTYPE
      !documentversion TYPE BAPI_DOC_AUX-DOCVERSION
      !getcomponents TYPE BAPI_DOC_AUX-FLAG OPTIONAL
      !getheader TYPE BAPI_DOC_AUX-FLAG OPTIONAL
      !getstructure TYPE BAPI_DOC_AUX-FLAG OPTIONAL
      !hostname TYPE BAPI_DOC_AUX-HOSTNAME OPTIONAL
      !originalpath TYPE BAPI_DOC_AUX-FILENAME OPTIONAL
      !pf_ftp_dest TYPE RFCDES-RFCDEST OPTIONAL
      !pf_http_dest TYPE RFCDES-RFCDEST OPTIONAL
    EXPORTING
      !return TYPE BAPIRET2
    CHANGING
      !components TYPE zif_zdms_types=>tt_bapi_doc_comp
      !documentfiles TYPE zif_zdms_types=>tt_bapi_doc_files2
      !documentstructure TYPE zif_zdms_types=>tt_bapi_doc_structure
    RAISING zcx_zdms_error.

  "! Wraps BAPI_DOCUMENT_CHANGE2.
  METHODS document_change2
    IMPORTING
      !accept_empty_bom TYPE BAPI_DOC_AUX-FLAG OPTIONAL
      !cad_mode TYPE CSDATA-XFELD OPTIONAL
      !docbomchangenumber TYPE BAPI_DOC_DRAW2-ECNUMBER OPTIONAL
      !docbomrevisionlevel TYPE BAPI_DOC_DRAW2-REVLEVEL OPTIONAL
      !docbomvalidfrom TYPE BAPI_DOC_DRAW2-VALIDFROMDATE OPTIONAL
      !documentdata TYPE BAPI_DOC_DRAW2
      !documentdatax TYPE BAPI_DOC_DRAWX2
      !documentnumber TYPE BAPI_DOC_AUX-DOCNUMBER
      !documentpart TYPE BAPI_DOC_AUX-DOCPART
      !documenttype TYPE BAPI_DOC_AUX-DOCTYPE
      !documentversion TYPE BAPI_DOC_AUX-DOCVERSION
      !hostname TYPE BAPI_DOC_AUX-HOSTNAME OPTIONAL
      !pf_ftp_dest TYPE RFCDES-RFCDEST OPTIONAL
      !pf_http_dest TYPE RFCDES-RFCDEST OPTIONAL
      !sendcompletebom TYPE BAPI_DOC_AUX-FLAG OPTIONAL
    EXPORTING
      !return TYPE BAPIRET2
    CHANGING
      !characteristicvalues TYPE zif_zdms_types=>tt_bapi_characteristic_values
      !classallocations TYPE zif_zdms_types=>tt_bapi_class_allocation
      !components TYPE zif_zdms_types=>tt_bapi_doc_comp
      !documentdescriptions TYPE zif_zdms_types=>tt_bapi_doc_drat
      !documentfiles TYPE zif_zdms_types=>tt_bapi_doc_files2
      !documentstructure TYPE zif_zdms_types=>tt_bapi_doc_structure
      !longtexts TYPE zif_zdms_types=>tt_bapi_doc_text
      !objectlinks TYPE zif_zdms_types=>tt_bapi_doc_drad
    RAISING zcx_zdms_error.

  "! Wraps BAPI_DOCUMENT_DELETE.
  METHODS document_delete
    IMPORTING
      !documentnumber TYPE BAPI_DOC_AUX-DOCNUMBER
      !documentpart TYPE BAPI_DOC_AUX-DOCPART
      !documenttype TYPE BAPI_DOC_AUX-DOCTYPE
      !documentversion TYPE BAPI_DOC_AUX-DOCVERSION
    EXPORTING
      !return TYPE BAPIRET2
    RAISING zcx_zdms_error.

ENDINTERFACE.
