*"* ZDMS — Document Management System (BUS2058) adapter. Generated (phase 2).
*"* Optional zif_zdms_dms_exit runs before/after each FM call.
CLASS zcl_zdms_dms DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES zif_zdms_dms.
    METHODS constructor
      IMPORTING !io_exit TYPE REF TO zif_zdms_dms_exit OPTIONAL.
  PRIVATE SECTION.
    DATA mo_exit TYPE REF TO zif_zdms_dms_exit.
ENDCLASS.

CLASS zcl_zdms_dms IMPLEMENTATION.

  METHOD constructor.
    mo_exit = io_exit.
  ENDMETHOD.

  METHOD zif_zdms_dms~document_getdetail2.
    DATA l_documentnumber TYPE BAPI_DOC_AUX-DOCNUMBER.
    DATA l_documentpart TYPE BAPI_DOC_AUX-DOCPART.
    DATA l_documenttype TYPE BAPI_DOC_AUX-DOCTYPE.
    DATA l_documentversion TYPE BAPI_DOC_AUX-DOCVERSION.
    DATA l_getactivefiles TYPE BAPI_DOC_AUX-FLAG.
    DATA l_getclassification TYPE BAPI_DOC_AUX-FLAG.
    DATA l_getcomponents TYPE BAPI_DOC_AUX-FLAG.
    DATA l_getdocdescriptions TYPE BAPI_DOC_AUX-FLAG.
    DATA l_getdocfiles TYPE BAPI_DOC_AUX-FLAG.
    DATA l_getlongtexts TYPE BAPI_DOC_AUX-FLAG.
    DATA l_getobjectlinks TYPE BAPI_DOC_AUX-FLAG.
    DATA l_getstatuslog TYPE BAPI_DOC_AUX-FLAG.
    DATA l_getstructure TYPE BAPI_DOC_AUX-FLAG.
    DATA l_getwhereused TYPE BAPI_DOC_AUX-FLAG.
    DATA l_hostname TYPE BAPI_DOC_AUX-HOSTNAME.
    DATA l_inherited TYPE BAPI_DOC_AUX-FLAG.
    DATA l_pf_bapi_call TYPE MCDOK-ACTION.
    DATA l_documentdata TYPE BAPI_DOC_DRAW2.
    DATA l_return TYPE BAPIRET2.
    DATA l_characteristicvalues TYPE zif_zdms_types=>tt_bapi_characteristic_values.
    DATA l_classallocations TYPE zif_zdms_types=>tt_bapi_class_allocation.
    DATA l_components TYPE zif_zdms_types=>tt_bapi_doc_comp.
    DATA l_documentdescriptions TYPE zif_zdms_types=>tt_bapi_doc_drat.
    DATA l_documentfiles TYPE zif_zdms_types=>tt_bapi_doc_files2.
    DATA l_documentstructure TYPE zif_zdms_types=>tt_bapi_doc_structure.
    DATA l_longtexts TYPE zif_zdms_types=>tt_bapi_doc_text.
    DATA l_objectlinks TYPE zif_zdms_types=>tt_bapi_doc_drad.
    DATA l_statuslog TYPE zif_zdms_types=>tt_bapi_doc_drap.
    DATA l_whereusedlist TYPE zif_zdms_types=>tt_bapi_doc_structure.
    l_documentnumber = documentnumber.
    l_documentpart = documentpart.
    l_documenttype = documenttype.
    l_documentversion = documentversion.
    l_getactivefiles = getactivefiles.
    l_getclassification = getclassification.
    l_getcomponents = getcomponents.
    l_getdocdescriptions = getdocdescriptions.
    l_getdocfiles = getdocfiles.
    l_getlongtexts = getlongtexts.
    l_getobjectlinks = getobjectlinks.
    l_getstatuslog = getstatuslog.
    l_getstructure = getstructure.
    l_getwhereused = getwhereused.
    l_hostname = hostname.
    l_inherited = inherited.
    l_pf_bapi_call = pf_bapi_call.
    l_characteristicvalues = characteristicvalues.
    l_classallocations = classallocations.
    l_components = components.
    l_documentdescriptions = documentdescriptions.
    l_documentfiles = documentfiles.
    l_documentstructure = documentstructure.
    l_longtexts = longtexts.
    l_objectlinks = objectlinks.
    l_statuslog = statuslog.
    l_whereusedlist = whereusedlist.

    IF mo_exit IS BOUND.
      mo_exit->before_document_getdetail2( CHANGING
        documentnumber = l_documentnumber
        documentpart = l_documentpart
        documenttype = l_documenttype
        documentversion = l_documentversion
        getactivefiles = l_getactivefiles
        getclassification = l_getclassification
        getcomponents = l_getcomponents
        getdocdescriptions = l_getdocdescriptions
        getdocfiles = l_getdocfiles
        getlongtexts = l_getlongtexts
        getobjectlinks = l_getobjectlinks
        getstatuslog = l_getstatuslog
        getstructure = l_getstructure
        getwhereused = l_getwhereused
        hostname = l_hostname
        inherited = l_inherited
        pf_bapi_call = l_pf_bapi_call
        documentdata = l_documentdata
        return = l_return
        characteristicvalues = l_characteristicvalues
        classallocations = l_classallocations
        components = l_components
        documentdescriptions = l_documentdescriptions
        documentfiles = l_documentfiles
        documentstructure = l_documentstructure
        longtexts = l_longtexts
        objectlinks = l_objectlinks
        statuslog = l_statuslog
        whereusedlist = l_whereusedlist ).
    ENDIF.

    CALL FUNCTION 'BAPI_DOCUMENT_GETDETAIL2'
      EXPORTING
        DOCUMENTNUMBER     = l_documentnumber
        DOCUMENTPART       = l_documentpart
        DOCUMENTTYPE       = l_documenttype
        DOCUMENTVERSION    = l_documentversion
        GETACTIVEFILES     = l_getactivefiles
        GETCLASSIFICATION  = l_getclassification
        GETCOMPONENTS      = l_getcomponents
        GETDOCDESCRIPTIONS = l_getdocdescriptions
        GETDOCFILES        = l_getdocfiles
        GETLONGTEXTS       = l_getlongtexts
        GETOBJECTLINKS     = l_getobjectlinks
        GETSTATUSLOG       = l_getstatuslog
        GETSTRUCTURE       = l_getstructure
        GETWHEREUSED       = l_getwhereused
        HOSTNAME           = l_hostname
        INHERITED          = l_inherited
        PF_BAPI_CALL       = l_pf_bapi_call
      IMPORTING
        DOCUMENTDATA = l_documentdata
        RETURN       = l_return
      TABLES
        CHARACTERISTICVALUES = l_characteristicvalues
        CLASSALLOCATIONS     = l_classallocations
        COMPONENTS           = l_components
        DOCUMENTDESCRIPTIONS = l_documentdescriptions
        DOCUMENTFILES        = l_documentfiles
        DOCUMENTSTRUCTURE    = l_documentstructure
        LONGTEXTS            = l_longtexts
        OBJECTLINKS          = l_objectlinks
        STATUSLOG            = l_statuslog
        WHEREUSEDLIST        = l_whereusedlist.

    IF mo_exit IS BOUND.
      mo_exit->after_document_getdetail2( CHANGING
        documentnumber = l_documentnumber
        documentpart = l_documentpart
        documenttype = l_documenttype
        documentversion = l_documentversion
        getactivefiles = l_getactivefiles
        getclassification = l_getclassification
        getcomponents = l_getcomponents
        getdocdescriptions = l_getdocdescriptions
        getdocfiles = l_getdocfiles
        getlongtexts = l_getlongtexts
        getobjectlinks = l_getobjectlinks
        getstatuslog = l_getstatuslog
        getstructure = l_getstructure
        getwhereused = l_getwhereused
        hostname = l_hostname
        inherited = l_inherited
        pf_bapi_call = l_pf_bapi_call
        documentdata = l_documentdata
        return = l_return
        characteristicvalues = l_characteristicvalues
        classallocations = l_classallocations
        components = l_components
        documentdescriptions = l_documentdescriptions
        documentfiles = l_documentfiles
        documentstructure = l_documentstructure
        longtexts = l_longtexts
        objectlinks = l_objectlinks
        statuslog = l_statuslog
        whereusedlist = l_whereusedlist ).
    ENDIF.

    documentdata = l_documentdata.
    return = l_return.
    characteristicvalues = l_characteristicvalues.
    classallocations = l_classallocations.
    components = l_components.
    documentdescriptions = l_documentdescriptions.
    documentfiles = l_documentfiles.
    documentstructure = l_documentstructure.
    longtexts = l_longtexts.
    objectlinks = l_objectlinks.
    statuslog = l_statuslog.
    whereusedlist = l_whereusedlist.
  ENDMETHOD.

  METHOD zif_zdms_dms~document_getlist2.
    DATA l_classno TYPE BAPI1003_KEY-CLASSNUM.
    DATA l_classtype TYPE BAPI1003_KEY-CLASSTYPE.
    DATA l_folder_key TYPE BAPI_DOC_KEYS.
    DATA l_fulltext_active TYPE SYST-DATAR.
    DATA l_fulltext_and TYPE MCDOK-IDX_EXPR_OR.
    DATA l_fulltext_or TYPE MCDOK-IDX_EXPR_OR.
    DATA l_fulltext_searchstring TYPE DMS_KPRO_IDX01-VALUE.
    DATA l_fulltext_searchtype TYPE MCDOK-IDX_SEARCH_TYPE.
    DATA l_getclassification TYPE BAPI_DOC_AUX-FLAG.
    DATA l_getcomponents TYPE BAPI_DOC_AUX-FLAG.
    DATA l_getdocdata TYPE BAPI_DOC_AUX-FLAG.
    DATA l_getdocdescriptions TYPE BAPI_DOC_AUX-FLAG.
    DATA l_getdocfiles TYPE BAPI_DOC_AUX-FLAG.
    DATA l_getlongtexts TYPE BAPI_DOC_AUX-FLAG.
    DATA l_getobjectlinks TYPE BAPI_DOC_AUX-FLAG.
    DATA l_getstatuslog TYPE BAPI_DOC_AUX-FLAG.
    DATA l_getstructures TYPE BAPI_DOC_AUX-FLAG.
    DATA l_getwhereused TYPE BAPI_DOC_AUX-FLAG.
    DATA l_get_fulltext_active TYPE SYST-DATAR.
    DATA l_language TYPE BAPI_DOC_DRAT-LANGUAGE.
    DATA l_language_iso TYPE BAPI_DOC_DRAT-LANGUAGE_ISO.
    DATA l_latest TYPE BAPI_DOC_AUX-FLAG.
    DATA l_latestreleased TYPE BAPI_DOC_AUX-FLAG.
    DATA l_maxrows TYPE BAPI_DOC_AUX-MAXROWS.
    DATA l_select_documentdata TYPE BAPI_DOC_DRAW2.
    DATA l_status_enddate TYPE SYST-DATUM.
    DATA l_status_startdate TYPE SYST-DATUM.
    DATA l_e_fulltext_active TYPE SYST-DATAR.
    DATA l_foundrows TYPE BAPI_DOC_AUX-MAXROWS.
    DATA l_return TYPE BAPIRET2.
    DATA l_alloclist TYPE zif_zdms_types=>tt_bapi1003_alloc_list2.
    DATA l_all_returns TYPE zif_zdms_types=>tt_bapiret2.
    DATA l_characteristicvalues TYPE zif_zdms_types=>tt_bapi_char_values_keys.
    DATA l_classallocations TYPE zif_zdms_types=>tt_bapi_class_allocation_keys.
    DATA l_classnumrange TYPE zif_zdms_types=>tt_bapi1003_class_num_range.
    DATA l_class_selection TYPE zif_zdms_types=>tt_dmscls_simple_selection.
    DATA l_components TYPE zif_zdms_types=>tt_bapi_doc_comp_keys.
    DATA l_docnumberselection TYPE zif_zdms_types=>tt_bapi_doc_selnr.
    DATA l_documentdata TYPE zif_zdms_types=>tt_bapi_doc_draw2.
    DATA l_documentdescriptions TYPE zif_zdms_types=>tt_bapi_doc_drat_keys.
    DATA l_documentfiles TYPE zif_zdms_types=>tt_bapi_doc_files2_keys.
    DATA l_documentstructures TYPE zif_zdms_types=>tt_bapi_doc_structure_keys.
    DATA l_longtexts TYPE zif_zdms_types=>tt_bapi_doc_text_keys.
    DATA l_objectlinks TYPE zif_zdms_types=>tt_bapi_doc_drad_keys.
    DATA l_objlinkselection TYPE zif_zdms_types=>tt_seldrad.
    DATA l_statuslog TYPE zif_zdms_types=>tt_bapi_doc_drap_keys.
    DATA l_whereusedlists TYPE zif_zdms_types=>tt_bapi_doc_structure_keys.
    l_classno = classno.
    l_classtype = classtype.
    l_folder_key = folder_key.
    l_fulltext_active = fulltext_active.
    l_fulltext_and = fulltext_and.
    l_fulltext_or = fulltext_or.
    l_fulltext_searchstring = fulltext_searchstring.
    l_fulltext_searchtype = fulltext_searchtype.
    l_getclassification = getclassification.
    l_getcomponents = getcomponents.
    l_getdocdata = getdocdata.
    l_getdocdescriptions = getdocdescriptions.
    l_getdocfiles = getdocfiles.
    l_getlongtexts = getlongtexts.
    l_getobjectlinks = getobjectlinks.
    l_getstatuslog = getstatuslog.
    l_getstructures = getstructures.
    l_getwhereused = getwhereused.
    l_get_fulltext_active = get_fulltext_active.
    l_language = language.
    l_language_iso = language_iso.
    l_latest = latest.
    l_latestreleased = latestreleased.
    l_maxrows = maxrows.
    l_select_documentdata = select_documentdata.
    l_status_enddate = status_enddate.
    l_status_startdate = status_startdate.
    l_alloclist = alloclist.
    l_all_returns = all_returns.
    l_characteristicvalues = characteristicvalues.
    l_classallocations = classallocations.
    l_classnumrange = classnumrange.
    l_class_selection = class_selection.
    l_components = components.
    l_docnumberselection = docnumberselection.
    l_documentdata = documentdata.
    l_documentdescriptions = documentdescriptions.
    l_documentfiles = documentfiles.
    l_documentstructures = documentstructures.
    l_longtexts = longtexts.
    l_objectlinks = objectlinks.
    l_objlinkselection = objlinkselection.
    l_statuslog = statuslog.
    l_whereusedlists = whereusedlists.

    IF mo_exit IS BOUND.
      mo_exit->before_document_getlist2( CHANGING
        classno = l_classno
        classtype = l_classtype
        folder_key = l_folder_key
        fulltext_active = l_fulltext_active
        fulltext_and = l_fulltext_and
        fulltext_or = l_fulltext_or
        fulltext_searchstring = l_fulltext_searchstring
        fulltext_searchtype = l_fulltext_searchtype
        getclassification = l_getclassification
        getcomponents = l_getcomponents
        getdocdata = l_getdocdata
        getdocdescriptions = l_getdocdescriptions
        getdocfiles = l_getdocfiles
        getlongtexts = l_getlongtexts
        getobjectlinks = l_getobjectlinks
        getstatuslog = l_getstatuslog
        getstructures = l_getstructures
        getwhereused = l_getwhereused
        get_fulltext_active = l_get_fulltext_active
        language = l_language
        language_iso = l_language_iso
        latest = l_latest
        latestreleased = l_latestreleased
        maxrows = l_maxrows
        select_documentdata = l_select_documentdata
        status_enddate = l_status_enddate
        status_startdate = l_status_startdate
        e_fulltext_active = l_e_fulltext_active
        foundrows = l_foundrows
        return = l_return
        alloclist = l_alloclist
        all_returns = l_all_returns
        characteristicvalues = l_characteristicvalues
        classallocations = l_classallocations
        classnumrange = l_classnumrange
        class_selection = l_class_selection
        components = l_components
        docnumberselection = l_docnumberselection
        documentdata = l_documentdata
        documentdescriptions = l_documentdescriptions
        documentfiles = l_documentfiles
        documentstructures = l_documentstructures
        longtexts = l_longtexts
        objectlinks = l_objectlinks
        objlinkselection = l_objlinkselection
        statuslog = l_statuslog
        whereusedlists = l_whereusedlists ).
    ENDIF.

    CALL FUNCTION 'BAPI_DOCUMENT_GETLIST2'
      EXPORTING
        CLASSNO               = l_classno
        CLASSTYPE             = l_classtype
        FOLDER_KEY            = l_folder_key
        FULLTEXT_ACTIVE       = l_fulltext_active
        FULLTEXT_AND          = l_fulltext_and
        FULLTEXT_OR           = l_fulltext_or
        FULLTEXT_SEARCHSTRING = l_fulltext_searchstring
        FULLTEXT_SEARCHTYPE   = l_fulltext_searchtype
        GETCLASSIFICATION     = l_getclassification
        GETCOMPONENTS         = l_getcomponents
        GETDOCDATA            = l_getdocdata
        GETDOCDESCRIPTIONS    = l_getdocdescriptions
        GETDOCFILES           = l_getdocfiles
        GETLONGTEXTS          = l_getlongtexts
        GETOBJECTLINKS        = l_getobjectlinks
        GETSTATUSLOG          = l_getstatuslog
        GETSTRUCTURES         = l_getstructures
        GETWHEREUSED          = l_getwhereused
        GET_FULLTEXT_ACTIVE   = l_get_fulltext_active
        LANGUAGE              = l_language
        LANGUAGE_ISO          = l_language_iso
        LATEST                = l_latest
        LATESTRELEASED        = l_latestreleased
        MAXROWS               = l_maxrows
        SELECT_DOCUMENTDATA   = l_select_documentdata
        STATUS_ENDDATE        = l_status_enddate
        STATUS_STARTDATE      = l_status_startdate
      IMPORTING
        E_FULLTEXT_ACTIVE = l_e_fulltext_active
        FOUNDROWS         = l_foundrows
        RETURN            = l_return
      TABLES
        ALLOCLIST            = l_alloclist
        ALL_RETURNS          = l_all_returns
        CHARACTERISTICVALUES = l_characteristicvalues
        CLASSALLOCATIONS     = l_classallocations
        CLASSNUMRANGE        = l_classnumrange
        CLASS_SELECTION      = l_class_selection
        COMPONENTS           = l_components
        DOCNUMBERSELECTION   = l_docnumberselection
        DOCUMENTDATA         = l_documentdata
        DOCUMENTDESCRIPTIONS = l_documentdescriptions
        DOCUMENTFILES        = l_documentfiles
        DOCUMENTSTRUCTURES   = l_documentstructures
        LONGTEXTS            = l_longtexts
        OBJECTLINKS          = l_objectlinks
        OBJLINKSELECTION     = l_objlinkselection
        STATUSLOG            = l_statuslog
        WHEREUSEDLISTS       = l_whereusedlists.

    IF mo_exit IS BOUND.
      mo_exit->after_document_getlist2( CHANGING
        classno = l_classno
        classtype = l_classtype
        folder_key = l_folder_key
        fulltext_active = l_fulltext_active
        fulltext_and = l_fulltext_and
        fulltext_or = l_fulltext_or
        fulltext_searchstring = l_fulltext_searchstring
        fulltext_searchtype = l_fulltext_searchtype
        getclassification = l_getclassification
        getcomponents = l_getcomponents
        getdocdata = l_getdocdata
        getdocdescriptions = l_getdocdescriptions
        getdocfiles = l_getdocfiles
        getlongtexts = l_getlongtexts
        getobjectlinks = l_getobjectlinks
        getstatuslog = l_getstatuslog
        getstructures = l_getstructures
        getwhereused = l_getwhereused
        get_fulltext_active = l_get_fulltext_active
        language = l_language
        language_iso = l_language_iso
        latest = l_latest
        latestreleased = l_latestreleased
        maxrows = l_maxrows
        select_documentdata = l_select_documentdata
        status_enddate = l_status_enddate
        status_startdate = l_status_startdate
        e_fulltext_active = l_e_fulltext_active
        foundrows = l_foundrows
        return = l_return
        alloclist = l_alloclist
        all_returns = l_all_returns
        characteristicvalues = l_characteristicvalues
        classallocations = l_classallocations
        classnumrange = l_classnumrange
        class_selection = l_class_selection
        components = l_components
        docnumberselection = l_docnumberselection
        documentdata = l_documentdata
        documentdescriptions = l_documentdescriptions
        documentfiles = l_documentfiles
        documentstructures = l_documentstructures
        longtexts = l_longtexts
        objectlinks = l_objectlinks
        objlinkselection = l_objlinkselection
        statuslog = l_statuslog
        whereusedlists = l_whereusedlists ).
    ENDIF.

    e_fulltext_active = l_e_fulltext_active.
    foundrows = l_foundrows.
    return = l_return.
    alloclist = l_alloclist.
    all_returns = l_all_returns.
    characteristicvalues = l_characteristicvalues.
    classallocations = l_classallocations.
    classnumrange = l_classnumrange.
    class_selection = l_class_selection.
    components = l_components.
    docnumberselection = l_docnumberselection.
    documentdata = l_documentdata.
    documentdescriptions = l_documentdescriptions.
    documentfiles = l_documentfiles.
    documentstructures = l_documentstructures.
    longtexts = l_longtexts.
    objectlinks = l_objectlinks.
    objlinkselection = l_objlinkselection.
    statuslog = l_statuslog.
    whereusedlists = l_whereusedlists.
  ENDMETHOD.

  METHOD zif_zdms_dms~document_create2.
    DATA l_cad_mode TYPE CSDATA-XFELD.
    DATA l_defaultclass TYPE BAPI_DOC_AUX-FLAG.
    DATA l_docbomchangenumber TYPE BAPI_DOC_DRAW2-ECNUMBER.
    DATA l_docbomrevisionlevel TYPE BAPI_DOC_DRAW2-REVLEVEL.
    DATA l_docbomvalidfrom TYPE BAPI_DOC_DRAW2-VALIDFROMDATE.
    DATA l_documentdata TYPE BAPI_DOC_DRAW2.
    DATA l_hostname TYPE BAPI_DOC_AUX-HOSTNAME.
    DATA l_pf_ftp_dest TYPE RFCDES-RFCDEST.
    DATA l_pf_http_dest TYPE RFCDES-RFCDEST.
    DATA l_documentnumber TYPE BAPI_DOC_AUX-DOCNUMBER.
    DATA l_documentpart TYPE BAPI_DOC_AUX-DOCPART.
    DATA l_documenttype TYPE BAPI_DOC_AUX-DOCTYPE.
    DATA l_documentversion TYPE BAPI_DOC_AUX-DOCVERSION.
    DATA l_return TYPE BAPIRET2.
    DATA l_characteristicvalues TYPE zif_zdms_types=>tt_bapi_characteristic_values.
    DATA l_classallocations TYPE zif_zdms_types=>tt_bapi_class_allocation.
    DATA l_components TYPE zif_zdms_types=>tt_bapi_doc_comp.
    DATA l_documentdescriptions TYPE zif_zdms_types=>tt_bapi_doc_drat.
    DATA l_documentfiles TYPE zif_zdms_types=>tt_bapi_doc_files2.
    DATA l_documentstructure TYPE zif_zdms_types=>tt_bapi_doc_structure.
    DATA l_longtexts TYPE zif_zdms_types=>tt_bapi_doc_text.
    DATA l_objectlinks TYPE zif_zdms_types=>tt_bapi_doc_drad.
    l_cad_mode = cad_mode.
    l_defaultclass = defaultclass.
    l_docbomchangenumber = docbomchangenumber.
    l_docbomrevisionlevel = docbomrevisionlevel.
    l_docbomvalidfrom = docbomvalidfrom.
    l_documentdata = documentdata.
    l_hostname = hostname.
    l_pf_ftp_dest = pf_ftp_dest.
    l_pf_http_dest = pf_http_dest.
    l_characteristicvalues = characteristicvalues.
    l_classallocations = classallocations.
    l_components = components.
    l_documentdescriptions = documentdescriptions.
    l_documentfiles = documentfiles.
    l_documentstructure = documentstructure.
    l_longtexts = longtexts.
    l_objectlinks = objectlinks.

    IF mo_exit IS BOUND.
      mo_exit->before_document_create2( CHANGING
        cad_mode = l_cad_mode
        defaultclass = l_defaultclass
        docbomchangenumber = l_docbomchangenumber
        docbomrevisionlevel = l_docbomrevisionlevel
        docbomvalidfrom = l_docbomvalidfrom
        documentdata = l_documentdata
        hostname = l_hostname
        pf_ftp_dest = l_pf_ftp_dest
        pf_http_dest = l_pf_http_dest
        documentnumber = l_documentnumber
        documentpart = l_documentpart
        documenttype = l_documenttype
        documentversion = l_documentversion
        return = l_return
        characteristicvalues = l_characteristicvalues
        classallocations = l_classallocations
        components = l_components
        documentdescriptions = l_documentdescriptions
        documentfiles = l_documentfiles
        documentstructure = l_documentstructure
        longtexts = l_longtexts
        objectlinks = l_objectlinks ).
    ENDIF.

    CALL FUNCTION 'BAPI_DOCUMENT_CREATE2'
      EXPORTING
        CAD_MODE            = l_cad_mode
        DEFAULTCLASS        = l_defaultclass
        DOCBOMCHANGENUMBER  = l_docbomchangenumber
        DOCBOMREVISIONLEVEL = l_docbomrevisionlevel
        DOCBOMVALIDFROM     = l_docbomvalidfrom
        DOCUMENTDATA        = l_documentdata
        HOSTNAME            = l_hostname
        PF_FTP_DEST         = l_pf_ftp_dest
        PF_HTTP_DEST        = l_pf_http_dest
      IMPORTING
        DOCUMENTNUMBER  = l_documentnumber
        DOCUMENTPART    = l_documentpart
        DOCUMENTTYPE    = l_documenttype
        DOCUMENTVERSION = l_documentversion
        RETURN          = l_return
      TABLES
        CHARACTERISTICVALUES = l_characteristicvalues
        CLASSALLOCATIONS     = l_classallocations
        COMPONENTS           = l_components
        DOCUMENTDESCRIPTIONS = l_documentdescriptions
        DOCUMENTFILES        = l_documentfiles
        DOCUMENTSTRUCTURE    = l_documentstructure
        LONGTEXTS            = l_longtexts
        OBJECTLINKS          = l_objectlinks.

    IF mo_exit IS BOUND.
      mo_exit->after_document_create2( CHANGING
        cad_mode = l_cad_mode
        defaultclass = l_defaultclass
        docbomchangenumber = l_docbomchangenumber
        docbomrevisionlevel = l_docbomrevisionlevel
        docbomvalidfrom = l_docbomvalidfrom
        documentdata = l_documentdata
        hostname = l_hostname
        pf_ftp_dest = l_pf_ftp_dest
        pf_http_dest = l_pf_http_dest
        documentnumber = l_documentnumber
        documentpart = l_documentpart
        documenttype = l_documenttype
        documentversion = l_documentversion
        return = l_return
        characteristicvalues = l_characteristicvalues
        classallocations = l_classallocations
        components = l_components
        documentdescriptions = l_documentdescriptions
        documentfiles = l_documentfiles
        documentstructure = l_documentstructure
        longtexts = l_longtexts
        objectlinks = l_objectlinks ).
    ENDIF.

    documentnumber = l_documentnumber.
    documentpart = l_documentpart.
    documenttype = l_documenttype.
    documentversion = l_documentversion.
    return = l_return.
    characteristicvalues = l_characteristicvalues.
    classallocations = l_classallocations.
    components = l_components.
    documentdescriptions = l_documentdescriptions.
    documentfiles = l_documentfiles.
    documentstructure = l_documentstructure.
    longtexts = l_longtexts.
    objectlinks = l_objectlinks.
  ENDMETHOD.

  METHOD zif_zdms_dms~document_checkin2.
    DATA l_aennr TYPE BAPI_DOC_DRAW2-ECNUMBER.
    DATA l_documentnumber TYPE BAPI_DOC_AUX-DOCNUMBER.
    DATA l_documentpart TYPE BAPI_DOC_AUX-DOCPART.
    DATA l_documenttype TYPE BAPI_DOC_AUX-DOCTYPE.
    DATA l_documentversion TYPE BAPI_DOC_AUX-DOCVERSION.
    DATA l_hostname TYPE BAPI_DOC_AUX-HOSTNAME.
    DATA l_pf_ftp_dest TYPE RFCDES-RFCDEST.
    DATA l_pf_http_dest TYPE RFCDES-RFCDEST.
    DATA l_revlevel TYPE BAPI_DOC_DRAW2-REVLEVEL.
    DATA l_statusextern TYPE BAPI_DOC_DRAW-STATUSEXTERN.
    DATA l_statusintern TYPE BAPI_DOC_DRAW-STATUSINTERN.
    DATA l_statuslog TYPE BAPI_DOC_DRAW-STATUSLOG.
    DATA l_return TYPE BAPIRET2.
    DATA l_components TYPE zif_zdms_types=>tt_bapi_doc_comp.
    DATA l_documentfiles TYPE zif_zdms_types=>tt_bapi_doc_files2.
    DATA l_documentstructure TYPE zif_zdms_types=>tt_bapi_doc_structure.
    l_aennr = aennr.
    l_documentnumber = documentnumber.
    l_documentpart = documentpart.
    l_documenttype = documenttype.
    l_documentversion = documentversion.
    l_hostname = hostname.
    l_pf_ftp_dest = pf_ftp_dest.
    l_pf_http_dest = pf_http_dest.
    l_revlevel = revlevel.
    l_statusextern = statusextern.
    l_statusintern = statusintern.
    l_statuslog = statuslog.
    l_components = components.
    l_documentfiles = documentfiles.
    l_documentstructure = documentstructure.

    IF mo_exit IS BOUND.
      mo_exit->before_document_checkin2( CHANGING
        aennr = l_aennr
        documentnumber = l_documentnumber
        documentpart = l_documentpart
        documenttype = l_documenttype
        documentversion = l_documentversion
        hostname = l_hostname
        pf_ftp_dest = l_pf_ftp_dest
        pf_http_dest = l_pf_http_dest
        revlevel = l_revlevel
        statusextern = l_statusextern
        statusintern = l_statusintern
        statuslog = l_statuslog
        return = l_return
        components = l_components
        documentfiles = l_documentfiles
        documentstructure = l_documentstructure ).
    ENDIF.

    CALL FUNCTION 'BAPI_DOCUMENT_CHECKIN2'
      EXPORTING
        AENNR           = l_aennr
        DOCUMENTNUMBER  = l_documentnumber
        DOCUMENTPART    = l_documentpart
        DOCUMENTTYPE    = l_documenttype
        DOCUMENTVERSION = l_documentversion
        HOSTNAME        = l_hostname
        PF_FTP_DEST     = l_pf_ftp_dest
        PF_HTTP_DEST    = l_pf_http_dest
        REVLEVEL        = l_revlevel
        STATUSEXTERN    = l_statusextern
        STATUSINTERN    = l_statusintern
        STATUSLOG       = l_statuslog
      IMPORTING
        RETURN = l_return
      TABLES
        COMPONENTS        = l_components
        DOCUMENTFILES     = l_documentfiles
        DOCUMENTSTRUCTURE = l_documentstructure.

    IF mo_exit IS BOUND.
      mo_exit->after_document_checkin2( CHANGING
        aennr = l_aennr
        documentnumber = l_documentnumber
        documentpart = l_documentpart
        documenttype = l_documenttype
        documentversion = l_documentversion
        hostname = l_hostname
        pf_ftp_dest = l_pf_ftp_dest
        pf_http_dest = l_pf_http_dest
        revlevel = l_revlevel
        statusextern = l_statusextern
        statusintern = l_statusintern
        statuslog = l_statuslog
        return = l_return
        components = l_components
        documentfiles = l_documentfiles
        documentstructure = l_documentstructure ).
    ENDIF.

    return = l_return.
    components = l_components.
    documentfiles = l_documentfiles.
    documentstructure = l_documentstructure.
  ENDMETHOD.

  METHOD zif_zdms_dms~document_checkoutview2.
    DATA l_docbomchangenumber TYPE BAPI_DOC_DRAW2-ECNUMBER.
    DATA l_docbomrevisionlevel TYPE BAPI_DOC_DRAW2-REVLEVEL.
    DATA l_docbomvalidfrom TYPE BAPI_DOC_DRAW2-VALIDFROMDATE.
    DATA l_documentfile TYPE BAPI_DOC_FILES2.
    DATA l_documentnumber TYPE BAPI_DOC_AUX-DOCNUMBER.
    DATA l_documentpart TYPE BAPI_DOC_AUX-DOCPART.
    DATA l_documenttype TYPE BAPI_DOC_AUX-DOCTYPE.
    DATA l_documentversion TYPE BAPI_DOC_AUX-DOCVERSION.
    DATA l_getcomponents TYPE BAPI_DOC_AUX-FLAG.
    DATA l_getheader TYPE BAPI_DOC_AUX-FLAG.
    DATA l_getstructure TYPE BAPI_DOC_AUX-FLAG.
    DATA l_hostname TYPE BAPI_DOC_AUX-HOSTNAME.
    DATA l_originalpath TYPE BAPI_DOC_AUX-FILENAME.
    DATA l_pf_ftp_dest TYPE RFCDES-RFCDEST.
    DATA l_pf_http_dest TYPE RFCDES-RFCDEST.
    DATA l_return TYPE BAPIRET2.
    DATA l_components TYPE zif_zdms_types=>tt_bapi_doc_comp.
    DATA l_documentfiles TYPE zif_zdms_types=>tt_bapi_doc_files2.
    DATA l_documentstructure TYPE zif_zdms_types=>tt_bapi_doc_structure.
    l_docbomchangenumber = docbomchangenumber.
    l_docbomrevisionlevel = docbomrevisionlevel.
    l_docbomvalidfrom = docbomvalidfrom.
    l_documentfile = documentfile.
    l_documentnumber = documentnumber.
    l_documentpart = documentpart.
    l_documenttype = documenttype.
    l_documentversion = documentversion.
    l_getcomponents = getcomponents.
    l_getheader = getheader.
    l_getstructure = getstructure.
    l_hostname = hostname.
    l_originalpath = originalpath.
    l_pf_ftp_dest = pf_ftp_dest.
    l_pf_http_dest = pf_http_dest.
    l_components = components.
    l_documentfiles = documentfiles.
    l_documentstructure = documentstructure.

    IF mo_exit IS BOUND.
      mo_exit->before_document_checkoutview2( CHANGING
        docbomchangenumber = l_docbomchangenumber
        docbomrevisionlevel = l_docbomrevisionlevel
        docbomvalidfrom = l_docbomvalidfrom
        documentfile = l_documentfile
        documentnumber = l_documentnumber
        documentpart = l_documentpart
        documenttype = l_documenttype
        documentversion = l_documentversion
        getcomponents = l_getcomponents
        getheader = l_getheader
        getstructure = l_getstructure
        hostname = l_hostname
        originalpath = l_originalpath
        pf_ftp_dest = l_pf_ftp_dest
        pf_http_dest = l_pf_http_dest
        return = l_return
        components = l_components
        documentfiles = l_documentfiles
        documentstructure = l_documentstructure ).
    ENDIF.

    CALL FUNCTION 'BAPI_DOCUMENT_CHECKOUTVIEW2'
      EXPORTING
        DOCBOMCHANGENUMBER  = l_docbomchangenumber
        DOCBOMREVISIONLEVEL = l_docbomrevisionlevel
        DOCBOMVALIDFROM     = l_docbomvalidfrom
        DOCUMENTFILE        = l_documentfile
        DOCUMENTNUMBER      = l_documentnumber
        DOCUMENTPART        = l_documentpart
        DOCUMENTTYPE        = l_documenttype
        DOCUMENTVERSION     = l_documentversion
        GETCOMPONENTS       = l_getcomponents
        GETHEADER           = l_getheader
        GETSTRUCTURE        = l_getstructure
        HOSTNAME            = l_hostname
        ORIGINALPATH        = l_originalpath
        PF_FTP_DEST         = l_pf_ftp_dest
        PF_HTTP_DEST        = l_pf_http_dest
      IMPORTING
        RETURN = l_return
      TABLES
        COMPONENTS        = l_components
        DOCUMENTFILES     = l_documentfiles
        DOCUMENTSTRUCTURE = l_documentstructure.

    IF mo_exit IS BOUND.
      mo_exit->after_document_checkoutview2( CHANGING
        docbomchangenumber = l_docbomchangenumber
        docbomrevisionlevel = l_docbomrevisionlevel
        docbomvalidfrom = l_docbomvalidfrom
        documentfile = l_documentfile
        documentnumber = l_documentnumber
        documentpart = l_documentpart
        documenttype = l_documenttype
        documentversion = l_documentversion
        getcomponents = l_getcomponents
        getheader = l_getheader
        getstructure = l_getstructure
        hostname = l_hostname
        originalpath = l_originalpath
        pf_ftp_dest = l_pf_ftp_dest
        pf_http_dest = l_pf_http_dest
        return = l_return
        components = l_components
        documentfiles = l_documentfiles
        documentstructure = l_documentstructure ).
    ENDIF.

    return = l_return.
    components = l_components.
    documentfiles = l_documentfiles.
    documentstructure = l_documentstructure.
  ENDMETHOD.

  METHOD zif_zdms_dms~document_change2.
    DATA l_accept_empty_bom TYPE BAPI_DOC_AUX-FLAG.
    DATA l_cad_mode TYPE CSDATA-XFELD.
    DATA l_docbomchangenumber TYPE BAPI_DOC_DRAW2-ECNUMBER.
    DATA l_docbomrevisionlevel TYPE BAPI_DOC_DRAW2-REVLEVEL.
    DATA l_docbomvalidfrom TYPE BAPI_DOC_DRAW2-VALIDFROMDATE.
    DATA l_documentdata TYPE BAPI_DOC_DRAW2.
    DATA l_documentdatax TYPE BAPI_DOC_DRAWX2.
    DATA l_documentnumber TYPE BAPI_DOC_AUX-DOCNUMBER.
    DATA l_documentpart TYPE BAPI_DOC_AUX-DOCPART.
    DATA l_documenttype TYPE BAPI_DOC_AUX-DOCTYPE.
    DATA l_documentversion TYPE BAPI_DOC_AUX-DOCVERSION.
    DATA l_hostname TYPE BAPI_DOC_AUX-HOSTNAME.
    DATA l_pf_ftp_dest TYPE RFCDES-RFCDEST.
    DATA l_pf_http_dest TYPE RFCDES-RFCDEST.
    DATA l_sendcompletebom TYPE BAPI_DOC_AUX-FLAG.
    DATA l_return TYPE BAPIRET2.
    DATA l_characteristicvalues TYPE zif_zdms_types=>tt_bapi_characteristic_values.
    DATA l_classallocations TYPE zif_zdms_types=>tt_bapi_class_allocation.
    DATA l_components TYPE zif_zdms_types=>tt_bapi_doc_comp.
    DATA l_documentdescriptions TYPE zif_zdms_types=>tt_bapi_doc_drat.
    DATA l_documentfiles TYPE zif_zdms_types=>tt_bapi_doc_files2.
    DATA l_documentstructure TYPE zif_zdms_types=>tt_bapi_doc_structure.
    DATA l_longtexts TYPE zif_zdms_types=>tt_bapi_doc_text.
    DATA l_objectlinks TYPE zif_zdms_types=>tt_bapi_doc_drad.
    l_accept_empty_bom = accept_empty_bom.
    l_cad_mode = cad_mode.
    l_docbomchangenumber = docbomchangenumber.
    l_docbomrevisionlevel = docbomrevisionlevel.
    l_docbomvalidfrom = docbomvalidfrom.
    l_documentdata = documentdata.
    l_documentdatax = documentdatax.
    l_documentnumber = documentnumber.
    l_documentpart = documentpart.
    l_documenttype = documenttype.
    l_documentversion = documentversion.
    l_hostname = hostname.
    l_pf_ftp_dest = pf_ftp_dest.
    l_pf_http_dest = pf_http_dest.
    l_sendcompletebom = sendcompletebom.
    l_characteristicvalues = characteristicvalues.
    l_classallocations = classallocations.
    l_components = components.
    l_documentdescriptions = documentdescriptions.
    l_documentfiles = documentfiles.
    l_documentstructure = documentstructure.
    l_longtexts = longtexts.
    l_objectlinks = objectlinks.

    IF mo_exit IS BOUND.
      mo_exit->before_document_change2( CHANGING
        accept_empty_bom = l_accept_empty_bom
        cad_mode = l_cad_mode
        docbomchangenumber = l_docbomchangenumber
        docbomrevisionlevel = l_docbomrevisionlevel
        docbomvalidfrom = l_docbomvalidfrom
        documentdata = l_documentdata
        documentdatax = l_documentdatax
        documentnumber = l_documentnumber
        documentpart = l_documentpart
        documenttype = l_documenttype
        documentversion = l_documentversion
        hostname = l_hostname
        pf_ftp_dest = l_pf_ftp_dest
        pf_http_dest = l_pf_http_dest
        sendcompletebom = l_sendcompletebom
        return = l_return
        characteristicvalues = l_characteristicvalues
        classallocations = l_classallocations
        components = l_components
        documentdescriptions = l_documentdescriptions
        documentfiles = l_documentfiles
        documentstructure = l_documentstructure
        longtexts = l_longtexts
        objectlinks = l_objectlinks ).
    ENDIF.

    CALL FUNCTION 'BAPI_DOCUMENT_CHANGE2'
      EXPORTING
        ACCEPT_EMPTY_BOM    = l_accept_empty_bom
        CAD_MODE            = l_cad_mode
        DOCBOMCHANGENUMBER  = l_docbomchangenumber
        DOCBOMREVISIONLEVEL = l_docbomrevisionlevel
        DOCBOMVALIDFROM     = l_docbomvalidfrom
        DOCUMENTDATA        = l_documentdata
        DOCUMENTDATAX       = l_documentdatax
        DOCUMENTNUMBER      = l_documentnumber
        DOCUMENTPART        = l_documentpart
        DOCUMENTTYPE        = l_documenttype
        DOCUMENTVERSION     = l_documentversion
        HOSTNAME            = l_hostname
        PF_FTP_DEST         = l_pf_ftp_dest
        PF_HTTP_DEST        = l_pf_http_dest
        SENDCOMPLETEBOM     = l_sendcompletebom
      IMPORTING
        RETURN = l_return
      TABLES
        CHARACTERISTICVALUES = l_characteristicvalues
        CLASSALLOCATIONS     = l_classallocations
        COMPONENTS           = l_components
        DOCUMENTDESCRIPTIONS = l_documentdescriptions
        DOCUMENTFILES        = l_documentfiles
        DOCUMENTSTRUCTURE    = l_documentstructure
        LONGTEXTS            = l_longtexts
        OBJECTLINKS          = l_objectlinks.

    IF mo_exit IS BOUND.
      mo_exit->after_document_change2( CHANGING
        accept_empty_bom = l_accept_empty_bom
        cad_mode = l_cad_mode
        docbomchangenumber = l_docbomchangenumber
        docbomrevisionlevel = l_docbomrevisionlevel
        docbomvalidfrom = l_docbomvalidfrom
        documentdata = l_documentdata
        documentdatax = l_documentdatax
        documentnumber = l_documentnumber
        documentpart = l_documentpart
        documenttype = l_documenttype
        documentversion = l_documentversion
        hostname = l_hostname
        pf_ftp_dest = l_pf_ftp_dest
        pf_http_dest = l_pf_http_dest
        sendcompletebom = l_sendcompletebom
        return = l_return
        characteristicvalues = l_characteristicvalues
        classallocations = l_classallocations
        components = l_components
        documentdescriptions = l_documentdescriptions
        documentfiles = l_documentfiles
        documentstructure = l_documentstructure
        longtexts = l_longtexts
        objectlinks = l_objectlinks ).
    ENDIF.

    return = l_return.
    characteristicvalues = l_characteristicvalues.
    classallocations = l_classallocations.
    components = l_components.
    documentdescriptions = l_documentdescriptions.
    documentfiles = l_documentfiles.
    documentstructure = l_documentstructure.
    longtexts = l_longtexts.
    objectlinks = l_objectlinks.
  ENDMETHOD.

  METHOD zif_zdms_dms~document_delete.
    DATA l_documentnumber TYPE BAPI_DOC_AUX-DOCNUMBER.
    DATA l_documentpart TYPE BAPI_DOC_AUX-DOCPART.
    DATA l_documenttype TYPE BAPI_DOC_AUX-DOCTYPE.
    DATA l_documentversion TYPE BAPI_DOC_AUX-DOCVERSION.
    DATA l_return TYPE BAPIRET2.
    l_documentnumber = documentnumber.
    l_documentpart = documentpart.
    l_documenttype = documenttype.
    l_documentversion = documentversion.

    IF mo_exit IS BOUND.
      mo_exit->before_document_delete( CHANGING
        documentnumber = l_documentnumber
        documentpart = l_documentpart
        documenttype = l_documenttype
        documentversion = l_documentversion
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_DOCUMENT_DELETE'
      EXPORTING
        DOCUMENTNUMBER  = l_documentnumber
        DOCUMENTPART    = l_documentpart
        DOCUMENTTYPE    = l_documenttype
        DOCUMENTVERSION = l_documentversion
      IMPORTING
        RETURN = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_document_delete( CHANGING
        documentnumber = l_documentnumber
        documentpart = l_documentpart
        documenttype = l_documenttype
        documentversion = l_documentversion
        return = l_return ).
    ENDIF.

    return = l_return.
  ENDMETHOD.

ENDCLASS.
