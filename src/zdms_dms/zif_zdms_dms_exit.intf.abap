*"* ZDMS — Document Management System (BUS2058) BAdI-style exit. Generated (phase 2).
*"* Implement + inject into zcl_zdms_dms constructor to run custom
*"* logic before/after each FM call (enrich inputs, post-process outputs).
INTERFACE zif_zdms_dms_exit PUBLIC.

  METHODS before_document_getdetail2
    CHANGING
      !documentnumber TYPE BAPI_DOC_AUX-DOCNUMBER
      !documentpart TYPE BAPI_DOC_AUX-DOCPART
      !documenttype TYPE BAPI_DOC_AUX-DOCTYPE
      !documentversion TYPE BAPI_DOC_AUX-DOCVERSION
      !getactivefiles TYPE BAPI_DOC_AUX-FLAG
      !getclassification TYPE BAPI_DOC_AUX-FLAG
      !getcomponents TYPE BAPI_DOC_AUX-FLAG
      !getdocdescriptions TYPE BAPI_DOC_AUX-FLAG
      !getdocfiles TYPE BAPI_DOC_AUX-FLAG
      !getlongtexts TYPE BAPI_DOC_AUX-FLAG
      !getobjectlinks TYPE BAPI_DOC_AUX-FLAG
      !getstatuslog TYPE BAPI_DOC_AUX-FLAG
      !getstructure TYPE BAPI_DOC_AUX-FLAG
      !getwhereused TYPE BAPI_DOC_AUX-FLAG
      !hostname TYPE BAPI_DOC_AUX-HOSTNAME
      !inherited TYPE BAPI_DOC_AUX-FLAG
      !pf_bapi_call TYPE MCDOK-ACTION
      !documentdata TYPE BAPI_DOC_DRAW2
      !return TYPE BAPIRET2
      !characteristicvalues TYPE zif_zdms_types=>tt_bapi_characteristic_values
      !classallocations TYPE zif_zdms_types=>tt_bapi_class_allocation
      !components TYPE zif_zdms_types=>tt_bapi_doc_comp
      !documentdescriptions TYPE zif_zdms_types=>tt_bapi_doc_drat
      !documentfiles TYPE zif_zdms_types=>tt_bapi_doc_files2
      !documentstructure TYPE zif_zdms_types=>tt_bapi_doc_structure
      !longtexts TYPE zif_zdms_types=>tt_bapi_doc_text
      !objectlinks TYPE zif_zdms_types=>tt_bapi_doc_drad
      !statuslog TYPE zif_zdms_types=>tt_bapi_doc_drap
      !whereusedlist TYPE zif_zdms_types=>tt_bapi_doc_structure.
  METHODS after_document_getdetail2
    CHANGING
      !documentnumber TYPE BAPI_DOC_AUX-DOCNUMBER
      !documentpart TYPE BAPI_DOC_AUX-DOCPART
      !documenttype TYPE BAPI_DOC_AUX-DOCTYPE
      !documentversion TYPE BAPI_DOC_AUX-DOCVERSION
      !getactivefiles TYPE BAPI_DOC_AUX-FLAG
      !getclassification TYPE BAPI_DOC_AUX-FLAG
      !getcomponents TYPE BAPI_DOC_AUX-FLAG
      !getdocdescriptions TYPE BAPI_DOC_AUX-FLAG
      !getdocfiles TYPE BAPI_DOC_AUX-FLAG
      !getlongtexts TYPE BAPI_DOC_AUX-FLAG
      !getobjectlinks TYPE BAPI_DOC_AUX-FLAG
      !getstatuslog TYPE BAPI_DOC_AUX-FLAG
      !getstructure TYPE BAPI_DOC_AUX-FLAG
      !getwhereused TYPE BAPI_DOC_AUX-FLAG
      !hostname TYPE BAPI_DOC_AUX-HOSTNAME
      !inherited TYPE BAPI_DOC_AUX-FLAG
      !pf_bapi_call TYPE MCDOK-ACTION
      !documentdata TYPE BAPI_DOC_DRAW2
      !return TYPE BAPIRET2
      !characteristicvalues TYPE zif_zdms_types=>tt_bapi_characteristic_values
      !classallocations TYPE zif_zdms_types=>tt_bapi_class_allocation
      !components TYPE zif_zdms_types=>tt_bapi_doc_comp
      !documentdescriptions TYPE zif_zdms_types=>tt_bapi_doc_drat
      !documentfiles TYPE zif_zdms_types=>tt_bapi_doc_files2
      !documentstructure TYPE zif_zdms_types=>tt_bapi_doc_structure
      !longtexts TYPE zif_zdms_types=>tt_bapi_doc_text
      !objectlinks TYPE zif_zdms_types=>tt_bapi_doc_drad
      !statuslog TYPE zif_zdms_types=>tt_bapi_doc_drap
      !whereusedlist TYPE zif_zdms_types=>tt_bapi_doc_structure.

  METHODS before_document_getlist2
    CHANGING
      !classno TYPE BAPI1003_KEY-CLASSNUM
      !classtype TYPE BAPI1003_KEY-CLASSTYPE
      !folder_key TYPE BAPI_DOC_KEYS
      !fulltext_active TYPE SYST-DATAR
      !fulltext_and TYPE MCDOK-IDX_EXPR_OR
      !fulltext_or TYPE MCDOK-IDX_EXPR_OR
      !fulltext_searchstring TYPE DMS_KPRO_IDX01-VALUE
      !fulltext_searchtype TYPE MCDOK-IDX_SEARCH_TYPE
      !getclassification TYPE BAPI_DOC_AUX-FLAG
      !getcomponents TYPE BAPI_DOC_AUX-FLAG
      !getdocdata TYPE BAPI_DOC_AUX-FLAG
      !getdocdescriptions TYPE BAPI_DOC_AUX-FLAG
      !getdocfiles TYPE BAPI_DOC_AUX-FLAG
      !getlongtexts TYPE BAPI_DOC_AUX-FLAG
      !getobjectlinks TYPE BAPI_DOC_AUX-FLAG
      !getstatuslog TYPE BAPI_DOC_AUX-FLAG
      !getstructures TYPE BAPI_DOC_AUX-FLAG
      !getwhereused TYPE BAPI_DOC_AUX-FLAG
      !get_fulltext_active TYPE SYST-DATAR
      !language TYPE BAPI_DOC_DRAT-LANGUAGE
      !language_iso TYPE BAPI_DOC_DRAT-LANGUAGE_ISO
      !latest TYPE BAPI_DOC_AUX-FLAG
      !latestreleased TYPE BAPI_DOC_AUX-FLAG
      !maxrows TYPE BAPI_DOC_AUX-MAXROWS
      !select_documentdata TYPE BAPI_DOC_DRAW2
      !status_enddate TYPE SYST-DATUM
      !status_startdate TYPE SYST-DATUM
      !e_fulltext_active TYPE SYST-DATAR
      !foundrows TYPE BAPI_DOC_AUX-MAXROWS
      !return TYPE BAPIRET2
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
      !whereusedlists TYPE zif_zdms_types=>tt_bapi_doc_structure_keys.
  METHODS after_document_getlist2
    CHANGING
      !classno TYPE BAPI1003_KEY-CLASSNUM
      !classtype TYPE BAPI1003_KEY-CLASSTYPE
      !folder_key TYPE BAPI_DOC_KEYS
      !fulltext_active TYPE SYST-DATAR
      !fulltext_and TYPE MCDOK-IDX_EXPR_OR
      !fulltext_or TYPE MCDOK-IDX_EXPR_OR
      !fulltext_searchstring TYPE DMS_KPRO_IDX01-VALUE
      !fulltext_searchtype TYPE MCDOK-IDX_SEARCH_TYPE
      !getclassification TYPE BAPI_DOC_AUX-FLAG
      !getcomponents TYPE BAPI_DOC_AUX-FLAG
      !getdocdata TYPE BAPI_DOC_AUX-FLAG
      !getdocdescriptions TYPE BAPI_DOC_AUX-FLAG
      !getdocfiles TYPE BAPI_DOC_AUX-FLAG
      !getlongtexts TYPE BAPI_DOC_AUX-FLAG
      !getobjectlinks TYPE BAPI_DOC_AUX-FLAG
      !getstatuslog TYPE BAPI_DOC_AUX-FLAG
      !getstructures TYPE BAPI_DOC_AUX-FLAG
      !getwhereused TYPE BAPI_DOC_AUX-FLAG
      !get_fulltext_active TYPE SYST-DATAR
      !language TYPE BAPI_DOC_DRAT-LANGUAGE
      !language_iso TYPE BAPI_DOC_DRAT-LANGUAGE_ISO
      !latest TYPE BAPI_DOC_AUX-FLAG
      !latestreleased TYPE BAPI_DOC_AUX-FLAG
      !maxrows TYPE BAPI_DOC_AUX-MAXROWS
      !select_documentdata TYPE BAPI_DOC_DRAW2
      !status_enddate TYPE SYST-DATUM
      !status_startdate TYPE SYST-DATUM
      !e_fulltext_active TYPE SYST-DATAR
      !foundrows TYPE BAPI_DOC_AUX-MAXROWS
      !return TYPE BAPIRET2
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
      !whereusedlists TYPE zif_zdms_types=>tt_bapi_doc_structure_keys.

  METHODS before_document_create2
    CHANGING
      !cad_mode TYPE CSDATA-XFELD
      !defaultclass TYPE BAPI_DOC_AUX-FLAG
      !docbomchangenumber TYPE BAPI_DOC_DRAW2-ECNUMBER
      !docbomrevisionlevel TYPE BAPI_DOC_DRAW2-REVLEVEL
      !docbomvalidfrom TYPE BAPI_DOC_DRAW2-VALIDFROMDATE
      !documentdata TYPE BAPI_DOC_DRAW2
      !hostname TYPE BAPI_DOC_AUX-HOSTNAME
      !pf_ftp_dest TYPE RFCDES-RFCDEST
      !pf_http_dest TYPE RFCDES-RFCDEST
      !documentnumber TYPE BAPI_DOC_AUX-DOCNUMBER
      !documentpart TYPE BAPI_DOC_AUX-DOCPART
      !documenttype TYPE BAPI_DOC_AUX-DOCTYPE
      !documentversion TYPE BAPI_DOC_AUX-DOCVERSION
      !return TYPE BAPIRET2
      !characteristicvalues TYPE zif_zdms_types=>tt_bapi_characteristic_values
      !classallocations TYPE zif_zdms_types=>tt_bapi_class_allocation
      !components TYPE zif_zdms_types=>tt_bapi_doc_comp
      !documentdescriptions TYPE zif_zdms_types=>tt_bapi_doc_drat
      !documentfiles TYPE zif_zdms_types=>tt_bapi_doc_files2
      !documentstructure TYPE zif_zdms_types=>tt_bapi_doc_structure
      !longtexts TYPE zif_zdms_types=>tt_bapi_doc_text
      !objectlinks TYPE zif_zdms_types=>tt_bapi_doc_drad.
  METHODS after_document_create2
    CHANGING
      !cad_mode TYPE CSDATA-XFELD
      !defaultclass TYPE BAPI_DOC_AUX-FLAG
      !docbomchangenumber TYPE BAPI_DOC_DRAW2-ECNUMBER
      !docbomrevisionlevel TYPE BAPI_DOC_DRAW2-REVLEVEL
      !docbomvalidfrom TYPE BAPI_DOC_DRAW2-VALIDFROMDATE
      !documentdata TYPE BAPI_DOC_DRAW2
      !hostname TYPE BAPI_DOC_AUX-HOSTNAME
      !pf_ftp_dest TYPE RFCDES-RFCDEST
      !pf_http_dest TYPE RFCDES-RFCDEST
      !documentnumber TYPE BAPI_DOC_AUX-DOCNUMBER
      !documentpart TYPE BAPI_DOC_AUX-DOCPART
      !documenttype TYPE BAPI_DOC_AUX-DOCTYPE
      !documentversion TYPE BAPI_DOC_AUX-DOCVERSION
      !return TYPE BAPIRET2
      !characteristicvalues TYPE zif_zdms_types=>tt_bapi_characteristic_values
      !classallocations TYPE zif_zdms_types=>tt_bapi_class_allocation
      !components TYPE zif_zdms_types=>tt_bapi_doc_comp
      !documentdescriptions TYPE zif_zdms_types=>tt_bapi_doc_drat
      !documentfiles TYPE zif_zdms_types=>tt_bapi_doc_files2
      !documentstructure TYPE zif_zdms_types=>tt_bapi_doc_structure
      !longtexts TYPE zif_zdms_types=>tt_bapi_doc_text
      !objectlinks TYPE zif_zdms_types=>tt_bapi_doc_drad.

  METHODS before_document_checkin2
    CHANGING
      !aennr TYPE BAPI_DOC_DRAW2-ECNUMBER
      !documentnumber TYPE BAPI_DOC_AUX-DOCNUMBER
      !documentpart TYPE BAPI_DOC_AUX-DOCPART
      !documenttype TYPE BAPI_DOC_AUX-DOCTYPE
      !documentversion TYPE BAPI_DOC_AUX-DOCVERSION
      !hostname TYPE BAPI_DOC_AUX-HOSTNAME
      !pf_ftp_dest TYPE RFCDES-RFCDEST
      !pf_http_dest TYPE RFCDES-RFCDEST
      !revlevel TYPE BAPI_DOC_DRAW2-REVLEVEL
      !statusextern TYPE BAPI_DOC_DRAW-STATUSEXTERN
      !statusintern TYPE BAPI_DOC_DRAW-STATUSINTERN
      !statuslog TYPE BAPI_DOC_DRAW-STATUSLOG
      !return TYPE BAPIRET2
      !components TYPE zif_zdms_types=>tt_bapi_doc_comp
      !documentfiles TYPE zif_zdms_types=>tt_bapi_doc_files2
      !documentstructure TYPE zif_zdms_types=>tt_bapi_doc_structure.
  METHODS after_document_checkin2
    CHANGING
      !aennr TYPE BAPI_DOC_DRAW2-ECNUMBER
      !documentnumber TYPE BAPI_DOC_AUX-DOCNUMBER
      !documentpart TYPE BAPI_DOC_AUX-DOCPART
      !documenttype TYPE BAPI_DOC_AUX-DOCTYPE
      !documentversion TYPE BAPI_DOC_AUX-DOCVERSION
      !hostname TYPE BAPI_DOC_AUX-HOSTNAME
      !pf_ftp_dest TYPE RFCDES-RFCDEST
      !pf_http_dest TYPE RFCDES-RFCDEST
      !revlevel TYPE BAPI_DOC_DRAW2-REVLEVEL
      !statusextern TYPE BAPI_DOC_DRAW-STATUSEXTERN
      !statusintern TYPE BAPI_DOC_DRAW-STATUSINTERN
      !statuslog TYPE BAPI_DOC_DRAW-STATUSLOG
      !return TYPE BAPIRET2
      !components TYPE zif_zdms_types=>tt_bapi_doc_comp
      !documentfiles TYPE zif_zdms_types=>tt_bapi_doc_files2
      !documentstructure TYPE zif_zdms_types=>tt_bapi_doc_structure.

  METHODS before_document_checkoutview2
    CHANGING
      !docbomchangenumber TYPE BAPI_DOC_DRAW2-ECNUMBER
      !docbomrevisionlevel TYPE BAPI_DOC_DRAW2-REVLEVEL
      !docbomvalidfrom TYPE BAPI_DOC_DRAW2-VALIDFROMDATE
      !documentfile TYPE BAPI_DOC_FILES2
      !documentnumber TYPE BAPI_DOC_AUX-DOCNUMBER
      !documentpart TYPE BAPI_DOC_AUX-DOCPART
      !documenttype TYPE BAPI_DOC_AUX-DOCTYPE
      !documentversion TYPE BAPI_DOC_AUX-DOCVERSION
      !getcomponents TYPE BAPI_DOC_AUX-FLAG
      !getheader TYPE BAPI_DOC_AUX-FLAG
      !getstructure TYPE BAPI_DOC_AUX-FLAG
      !hostname TYPE BAPI_DOC_AUX-HOSTNAME
      !originalpath TYPE BAPI_DOC_AUX-FILENAME
      !pf_ftp_dest TYPE RFCDES-RFCDEST
      !pf_http_dest TYPE RFCDES-RFCDEST
      !return TYPE BAPIRET2
      !components TYPE zif_zdms_types=>tt_bapi_doc_comp
      !documentfiles TYPE zif_zdms_types=>tt_bapi_doc_files2
      !documentstructure TYPE zif_zdms_types=>tt_bapi_doc_structure.
  METHODS after_document_checkoutview2
    CHANGING
      !docbomchangenumber TYPE BAPI_DOC_DRAW2-ECNUMBER
      !docbomrevisionlevel TYPE BAPI_DOC_DRAW2-REVLEVEL
      !docbomvalidfrom TYPE BAPI_DOC_DRAW2-VALIDFROMDATE
      !documentfile TYPE BAPI_DOC_FILES2
      !documentnumber TYPE BAPI_DOC_AUX-DOCNUMBER
      !documentpart TYPE BAPI_DOC_AUX-DOCPART
      !documenttype TYPE BAPI_DOC_AUX-DOCTYPE
      !documentversion TYPE BAPI_DOC_AUX-DOCVERSION
      !getcomponents TYPE BAPI_DOC_AUX-FLAG
      !getheader TYPE BAPI_DOC_AUX-FLAG
      !getstructure TYPE BAPI_DOC_AUX-FLAG
      !hostname TYPE BAPI_DOC_AUX-HOSTNAME
      !originalpath TYPE BAPI_DOC_AUX-FILENAME
      !pf_ftp_dest TYPE RFCDES-RFCDEST
      !pf_http_dest TYPE RFCDES-RFCDEST
      !return TYPE BAPIRET2
      !components TYPE zif_zdms_types=>tt_bapi_doc_comp
      !documentfiles TYPE zif_zdms_types=>tt_bapi_doc_files2
      !documentstructure TYPE zif_zdms_types=>tt_bapi_doc_structure.

  METHODS before_document_change2
    CHANGING
      !accept_empty_bom TYPE BAPI_DOC_AUX-FLAG
      !cad_mode TYPE CSDATA-XFELD
      !docbomchangenumber TYPE BAPI_DOC_DRAW2-ECNUMBER
      !docbomrevisionlevel TYPE BAPI_DOC_DRAW2-REVLEVEL
      !docbomvalidfrom TYPE BAPI_DOC_DRAW2-VALIDFROMDATE
      !documentdata TYPE BAPI_DOC_DRAW2
      !documentdatax TYPE BAPI_DOC_DRAWX2
      !documentnumber TYPE BAPI_DOC_AUX-DOCNUMBER
      !documentpart TYPE BAPI_DOC_AUX-DOCPART
      !documenttype TYPE BAPI_DOC_AUX-DOCTYPE
      !documentversion TYPE BAPI_DOC_AUX-DOCVERSION
      !hostname TYPE BAPI_DOC_AUX-HOSTNAME
      !pf_ftp_dest TYPE RFCDES-RFCDEST
      !pf_http_dest TYPE RFCDES-RFCDEST
      !sendcompletebom TYPE BAPI_DOC_AUX-FLAG
      !return TYPE BAPIRET2
      !characteristicvalues TYPE zif_zdms_types=>tt_bapi_characteristic_values
      !classallocations TYPE zif_zdms_types=>tt_bapi_class_allocation
      !components TYPE zif_zdms_types=>tt_bapi_doc_comp
      !documentdescriptions TYPE zif_zdms_types=>tt_bapi_doc_drat
      !documentfiles TYPE zif_zdms_types=>tt_bapi_doc_files2
      !documentstructure TYPE zif_zdms_types=>tt_bapi_doc_structure
      !longtexts TYPE zif_zdms_types=>tt_bapi_doc_text
      !objectlinks TYPE zif_zdms_types=>tt_bapi_doc_drad.
  METHODS after_document_change2
    CHANGING
      !accept_empty_bom TYPE BAPI_DOC_AUX-FLAG
      !cad_mode TYPE CSDATA-XFELD
      !docbomchangenumber TYPE BAPI_DOC_DRAW2-ECNUMBER
      !docbomrevisionlevel TYPE BAPI_DOC_DRAW2-REVLEVEL
      !docbomvalidfrom TYPE BAPI_DOC_DRAW2-VALIDFROMDATE
      !documentdata TYPE BAPI_DOC_DRAW2
      !documentdatax TYPE BAPI_DOC_DRAWX2
      !documentnumber TYPE BAPI_DOC_AUX-DOCNUMBER
      !documentpart TYPE BAPI_DOC_AUX-DOCPART
      !documenttype TYPE BAPI_DOC_AUX-DOCTYPE
      !documentversion TYPE BAPI_DOC_AUX-DOCVERSION
      !hostname TYPE BAPI_DOC_AUX-HOSTNAME
      !pf_ftp_dest TYPE RFCDES-RFCDEST
      !pf_http_dest TYPE RFCDES-RFCDEST
      !sendcompletebom TYPE BAPI_DOC_AUX-FLAG
      !return TYPE BAPIRET2
      !characteristicvalues TYPE zif_zdms_types=>tt_bapi_characteristic_values
      !classallocations TYPE zif_zdms_types=>tt_bapi_class_allocation
      !components TYPE zif_zdms_types=>tt_bapi_doc_comp
      !documentdescriptions TYPE zif_zdms_types=>tt_bapi_doc_drat
      !documentfiles TYPE zif_zdms_types=>tt_bapi_doc_files2
      !documentstructure TYPE zif_zdms_types=>tt_bapi_doc_structure
      !longtexts TYPE zif_zdms_types=>tt_bapi_doc_text
      !objectlinks TYPE zif_zdms_types=>tt_bapi_doc_drad.

  METHODS before_document_delete
    CHANGING
      !documentnumber TYPE BAPI_DOC_AUX-DOCNUMBER
      !documentpart TYPE BAPI_DOC_AUX-DOCPART
      !documenttype TYPE BAPI_DOC_AUX-DOCTYPE
      !documentversion TYPE BAPI_DOC_AUX-DOCVERSION
      !return TYPE BAPIRET2.
  METHODS after_document_delete
    CHANGING
      !documentnumber TYPE BAPI_DOC_AUX-DOCNUMBER
      !documentpart TYPE BAPI_DOC_AUX-DOCPART
      !documenttype TYPE BAPI_DOC_AUX-DOCTYPE
      !documentversion TYPE BAPI_DOC_AUX-DOCVERSION
      !return TYPE BAPIRET2.

ENDINTERFACE.
