*"* ZDMS — OData V2 Model Provider (extension). Generated (phase 2).
*"* EntityTypes <- read FMs, FunctionImports <- write FMs.
CLASS zcl_zgw_dms_mpc_ext DEFINITION
  PUBLIC INHERITING FROM /iwbep/cl_mgw_push_abs_model CREATE PUBLIC.
  PUBLIC SECTION.
    METHODS define REDEFINITION.
ENDCLASS.

CLASS zcl_zgw_dms_mpc_ext IMPLEMENTATION.
  METHOD define.
    DATA lo_entity TYPE REF TO /iwbep/if_mgw_odata_entity_typ.
    DATA lo_prop   TYPE REF TO /iwbep/if_mgw_odata_property.
    DATA lo_action TYPE REF TO /iwbep/if_mgw_odata_action.

    " --- EntityType Document ---
    lo_entity = model->create_entity_type( iv_entity_type_name = 'Document' ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Documenttype' iv_abap_fieldname = 'DOCUMENTTYPE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop->set_is_key( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Documentnumber' iv_abap_fieldname = 'DOCUMENTNUMBER' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Documentversion' iv_abap_fieldname = 'DOCUMENTVERSION' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Documentpart' iv_abap_fieldname = 'DOCUMENTPART' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Description' iv_abap_fieldname = 'DESCRIPTION' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Username' iv_abap_fieldname = 'USERNAME' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Statusextern' iv_abap_fieldname = 'STATUSEXTERN' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Statusintern' iv_abap_fieldname = 'STATUSINTERN' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Statuslog' iv_abap_fieldname = 'STATUSLOG' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Laboratory' iv_abap_fieldname = 'LABORATORY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Ecnumber' iv_abap_fieldname = 'ECNUMBER' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Validfromdate' iv_abap_fieldname = 'VALIDFROMDATE' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Revlevel' iv_abap_fieldname = 'REVLEVEL' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Deleteindicator' iv_abap_fieldname = 'DELETEINDICATOR' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Cadindicator' iv_abap_fieldname = 'CADINDICATOR' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Structureindicator' iv_abap_fieldname = 'STRUCTUREINDICATOR' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Predocumentnumber' iv_abap_fieldname = 'PREDOCUMENTNUMBER' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Predocumentversion' iv_abap_fieldname = 'PREDOCUMENTVERSION' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Predocumentpart' iv_abap_fieldname = 'PREDOCUMENTPART' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Predocumenttype' iv_abap_fieldname = 'PREDOCUMENTTYPE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Authoritygroup' iv_abap_fieldname = 'AUTHORITYGROUP' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Docfile1' iv_abap_fieldname = 'DOCFILE1' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Datacarrier1' iv_abap_fieldname = 'DATACARRIER1' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Wsapplication1' iv_abap_fieldname = 'WSAPPLICATION1' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Docfile2' iv_abap_fieldname = 'DOCFILE2' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Datacarrier2' iv_abap_fieldname = 'DATACARRIER2' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Wsapplication2' iv_abap_fieldname = 'WSAPPLICATION2' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Vrldat' iv_abap_fieldname = 'VRLDAT' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Userdefined1' iv_abap_fieldname = 'USERDEFINED1' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Userdefined2' iv_abap_fieldname = 'USERDEFINED2' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Userdefined3' iv_abap_fieldname = 'USERDEFINED3' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Userdefined4' iv_abap_fieldname = 'USERDEFINED4' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Savedocfile1' iv_abap_fieldname = 'SAVEDOCFILE1' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Savedatacarrier1' iv_abap_fieldname = 'SAVEDATACARRIER1' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Savedocfile2' iv_abap_fieldname = 'SAVEDOCFILE2' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Savedatacarrier2' iv_abap_fieldname = 'SAVEDATACARRIER2' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Createdate' iv_abap_fieldname = 'CREATEDATE' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Refdocumentnumber' iv_abap_fieldname = 'REFDOCUMENTNUMBER' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Refdocumentpart' iv_abap_fieldname = 'REFDOCUMENTPART' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Refdocumentversion' iv_abap_fieldname = 'REFDOCUMENTVERSION' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Filesize1' iv_abap_fieldname = 'FILESIZE1' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Filesize2' iv_abap_fieldname = 'FILESIZE2' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Cmfixed' iv_abap_fieldname = 'CMFIXED' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Cmrelevance' iv_abap_fieldname = 'CMRELEVANCE' ).
    lo_prop->set_type_edm_string( ).
    model->create_entity_set( iv_entity_set_name = 'DocumentSet' iv_entity_type_name = 'Document' ).

    " --- EntityType GosConnection ---
    lo_entity = model->create_entity_type( iv_entity_type_name = 'GosConnection' ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Barcode' iv_abap_fieldname = 'BARCODE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop->set_is_key( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Classname' iv_abap_fieldname = 'CLASSNAME' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Classtype' iv_abap_fieldname = 'CLASSTYPE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Client' iv_abap_fieldname = 'CLIENT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CompCount' iv_abap_fieldname = 'COMP_COUNT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CompId' iv_abap_fieldname = 'COMP_ID' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Contrep' iv_abap_fieldname = 'CONTREP' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ContCateg' iv_abap_fieldname = 'CONT_CATEG' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Directory' iv_abap_fieldname = 'DIRECTORY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'DocClass' iv_abap_fieldname = 'DOC_CLASS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'DocCount' iv_abap_fieldname = 'DOC_COUNT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'DocId' iv_abap_fieldname = 'DOC_ID' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'DocVerNo' iv_abap_fieldname = 'DOC_VER_NO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'DocVarId' iv_abap_fieldname = 'DOC_VAR_ID' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'DocVarTg' iv_abap_fieldname = 'DOC_VAR_TG' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'DocType' iv_abap_fieldname = 'DOC_TYPE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'DoneBy' iv_abap_fieldname = 'DONE_BY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'DoneAt' iv_abap_fieldname = 'DONE_AT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ExDocId' iv_abap_fieldname = 'EX_DOC_ID' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Filename' iv_abap_fieldname = 'FILENAME' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Funcname' iv_abap_fieldname = 'FUNCNAME' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'KeyWord' iv_abap_fieldname = 'KEY_WORD' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'LogLevel' iv_abap_fieldname = 'LOG_LEVEL' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'LogSystem' iv_abap_fieldname = 'LOG_SYSTEM' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'LoioId' iv_abap_fieldname = 'LOIO_ID' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'LoioClass' iv_abap_fieldname = 'LOIO_CLASS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Method' iv_abap_fieldname = 'METHOD' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Mimetype' iv_abap_fieldname = 'MIMETYPE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Objkey' iv_abap_fieldname = 'OBJKEY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PhioId' iv_abap_fieldname = 'PHIO_ID' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PhioClass' iv_abap_fieldname = 'PHIO_CLASS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PropName' iv_abap_fieldname = 'PROP_NAME' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PropValue' iv_abap_fieldname = 'PROP_VALUE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'RelaId' iv_abap_fieldname = 'RELA_ID' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'RelaClass' iv_abap_fieldname = 'RELA_CLASS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'State' iv_abap_fieldname = 'STATE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Type' iv_abap_fieldname = 'TYPE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Uri' iv_abap_fieldname = 'URI' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'UriCount' iv_abap_fieldname = 'URI_COUNT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'UriLife' iv_abap_fieldname = 'URI_LIFE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'X' iv_abap_fieldname = 'X' ).
    lo_prop->set_type_edm_string( ).
    model->create_entity_set( iv_entity_set_name = 'GosConnectionSet' iv_entity_type_name = 'GosConnection' ).

    " --- EntityType GosUrl ---
    lo_entity = model->create_entity_type( iv_entity_type_name = 'GosUrl' ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Barcode' iv_abap_fieldname = 'BARCODE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop->set_is_key( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Classname' iv_abap_fieldname = 'CLASSNAME' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Classtype' iv_abap_fieldname = 'CLASSTYPE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Client' iv_abap_fieldname = 'CLIENT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CompCount' iv_abap_fieldname = 'COMP_COUNT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CompId' iv_abap_fieldname = 'COMP_ID' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Contrep' iv_abap_fieldname = 'CONTREP' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ContCateg' iv_abap_fieldname = 'CONT_CATEG' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Directory' iv_abap_fieldname = 'DIRECTORY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'DocClass' iv_abap_fieldname = 'DOC_CLASS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'DocCount' iv_abap_fieldname = 'DOC_COUNT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'DocId' iv_abap_fieldname = 'DOC_ID' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'DocVerNo' iv_abap_fieldname = 'DOC_VER_NO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'DocVarId' iv_abap_fieldname = 'DOC_VAR_ID' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'DocVarTg' iv_abap_fieldname = 'DOC_VAR_TG' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'DocType' iv_abap_fieldname = 'DOC_TYPE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'DoneBy' iv_abap_fieldname = 'DONE_BY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'DoneAt' iv_abap_fieldname = 'DONE_AT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ExDocId' iv_abap_fieldname = 'EX_DOC_ID' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Filename' iv_abap_fieldname = 'FILENAME' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Funcname' iv_abap_fieldname = 'FUNCNAME' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'KeyWord' iv_abap_fieldname = 'KEY_WORD' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'LogLevel' iv_abap_fieldname = 'LOG_LEVEL' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'LogSystem' iv_abap_fieldname = 'LOG_SYSTEM' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'LoioId' iv_abap_fieldname = 'LOIO_ID' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'LoioClass' iv_abap_fieldname = 'LOIO_CLASS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Method' iv_abap_fieldname = 'METHOD' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Mimetype' iv_abap_fieldname = 'MIMETYPE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Objkey' iv_abap_fieldname = 'OBJKEY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PhioId' iv_abap_fieldname = 'PHIO_ID' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PhioClass' iv_abap_fieldname = 'PHIO_CLASS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PropName' iv_abap_fieldname = 'PROP_NAME' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PropValue' iv_abap_fieldname = 'PROP_VALUE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'RelaId' iv_abap_fieldname = 'RELA_ID' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'RelaClass' iv_abap_fieldname = 'RELA_CLASS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'State' iv_abap_fieldname = 'STATE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Type' iv_abap_fieldname = 'TYPE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Uri' iv_abap_fieldname = 'URI' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'UriCount' iv_abap_fieldname = 'URI_COUNT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'UriLife' iv_abap_fieldname = 'URI_LIFE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'X' iv_abap_fieldname = 'X' ).
    lo_prop->set_type_edm_string( ).
    model->create_entity_set( iv_entity_set_name = 'GosUrlSet' iv_entity_type_name = 'GosUrl' ).

    " --- EntityType ArchiveObject ---
    lo_entity = model->create_entity_type( iv_entity_type_name = 'ArchiveObject' ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Sapabldate' iv_abap_fieldname = 'SAPABLDATE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop->set_is_key( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Sapablzeit' iv_abap_fieldname = 'SAPABLZEIT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Sapadokid' iv_abap_fieldname = 'SAPADOKID' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Saparcid' iv_abap_fieldname = 'SAPARCID' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Sapbzz' iv_abap_fieldname = 'SAPBZZ' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Sapdokstat' iv_abap_fieldname = 'SAPDOKSTAT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Sapdoktyp' iv_abap_fieldname = 'SAPDOKTYP' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Sapfktname' iv_abap_fieldname = 'SAPFKTNAME' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Sapnotiz' iv_abap_fieldname = 'SAPNOTIZ' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Sapparent' iv_abap_fieldname = 'SAPPARENT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Sappfad' iv_abap_fieldname = 'SAPPFAD' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Sappoolinf' iv_abap_fieldname = 'SAPPOOLINF' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Sapprgname' iv_abap_fieldname = 'SAPPRGNAME' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Sapreturnc' iv_abap_fieldname = 'SAPRETURNC' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Sapsaptemu' iv_abap_fieldname = 'SAPSAPTEMU' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Sapwinid' iv_abap_fieldname = 'SAPWINID' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Sapwintitl' iv_abap_fieldname = 'SAPWINTITL' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Sapobjid' iv_abap_fieldname = 'SAPOBJID' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Sapconnind' iv_abap_fieldname = 'SAPCONNIND' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Sapinfo' iv_abap_fieldname = 'SAPINFO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Sapbarcode' iv_abap_fieldname = 'SAPBARCODE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Sapstatus' iv_abap_fieldname = 'SAPSTATUS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Saparmod' iv_abap_fieldname = 'SAPARMOD' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Sappathful' iv_abap_fieldname = 'SAPPATHFUL' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Sapfiles' iv_abap_fieldname = 'SAPFILES' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Sapmessage' iv_abap_fieldname = 'SAPMESSAGE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Numberal' iv_abap_fieldname = 'NUMBERAL' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Sapinpath' iv_abap_fieldname = 'SAPINPATH' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Dokinfo' iv_abap_fieldname = 'DOKINFO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Hypnumber' iv_abap_fieldname = 'HYPNUMBER' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Area' iv_abap_fieldname = 'AREA' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Priority' iv_abap_fieldname = 'PRIORITY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Device' iv_abap_fieldname = 'DEVICE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Devicepath' iv_abap_fieldname = 'DEVICEPATH' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Length' iv_abap_fieldname = 'LENGTH' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Descript' iv_abap_fieldname = 'DESCRIPT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Return' iv_abap_fieldname = 'RETURN' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Searchkey' iv_abap_fieldname = 'SEARCHKEY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Filedirect' iv_abap_fieldname = 'FILEDIRECT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Offset' iv_abap_fieldname = 'OFFSET' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'DynpTitle' iv_abap_fieldname = 'DYNP_TITLE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Script' iv_abap_fieldname = 'SCRIPT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Uri' iv_abap_fieldname = 'URI' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Searchline' iv_abap_fieldname = 'SEARCHLINE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Casesensit' iv_abap_fieldname = 'CASESENSIT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Actualrang' iv_abap_fieldname = 'ACTUALRANG' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Globalrang' iv_abap_fieldname = 'GLOBALRANG' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Saeabedate' iv_abap_fieldname = 'SAEABEDATE' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Saeabltime' iv_abap_fieldname = 'SAEABLTIME' ).
    lo_prop->set_type_edm_time( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Premode' iv_abap_fieldname = 'PREMODE' ).
    lo_prop->set_type_edm_string( ).
    model->create_entity_set( iv_entity_set_name = 'ArchiveObjectSet' iv_entity_type_name = 'ArchiveObject' ).

    " --- EntityType ArchiveConnection ---
    lo_entity = model->create_entity_type( iv_entity_type_name = 'ArchiveConnection' ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Index' iv_abap_fieldname = 'INDEX' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop->set_is_key( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Pagno' iv_abap_fieldname = 'PAGNO' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Tabix' iv_abap_fieldname = 'TABIX' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Tfill' iv_abap_fieldname = 'TFILL' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Tlopc' iv_abap_fieldname = 'TLOPC' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Tmaxl' iv_abap_fieldname = 'TMAXL' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Toccu' iv_abap_fieldname = 'TOCCU' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Ttabc' iv_abap_fieldname = 'TTABC' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Tstis' iv_abap_fieldname = 'TSTIS' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Ttabi' iv_abap_fieldname = 'TTABI' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Dbcnt' iv_abap_fieldname = 'DBCNT' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Fdpos' iv_abap_fieldname = 'FDPOS' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Colno' iv_abap_fieldname = 'COLNO' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Linct' iv_abap_fieldname = 'LINCT' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Linno' iv_abap_fieldname = 'LINNO' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Linsz' iv_abap_fieldname = 'LINSZ' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Pagct' iv_abap_fieldname = 'PAGCT' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Macol' iv_abap_fieldname = 'MACOL' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Marow' iv_abap_fieldname = 'MAROW' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Tleng' iv_abap_fieldname = 'TLENG' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Sfoff' iv_abap_fieldname = 'SFOFF' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Willi' iv_abap_fieldname = 'WILLI' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Lilli' iv_abap_fieldname = 'LILLI' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Subrc' iv_abap_fieldname = 'SUBRC' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Fleng' iv_abap_fieldname = 'FLENG' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Cucol' iv_abap_fieldname = 'CUCOL' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Curow' iv_abap_fieldname = 'CUROW' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Lsind' iv_abap_fieldname = 'LSIND' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Listi' iv_abap_fieldname = 'LISTI' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Stepl' iv_abap_fieldname = 'STEPL' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Tpagi' iv_abap_fieldname = 'TPAGI' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Winx1' iv_abap_fieldname = 'WINX1' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Winy1' iv_abap_fieldname = 'WINY1' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Winx2' iv_abap_fieldname = 'WINX2' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Winy2' iv_abap_fieldname = 'WINY2' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Winco' iv_abap_fieldname = 'WINCO' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Winro' iv_abap_fieldname = 'WINRO' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Windi' iv_abap_fieldname = 'WINDI' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Srows' iv_abap_fieldname = 'SROWS' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Scols' iv_abap_fieldname = 'SCOLS' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Loopc' iv_abap_fieldname = 'LOOPC' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Folen' iv_abap_fieldname = 'FOLEN' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Fodec' iv_abap_fieldname = 'FODEC' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Tzone' iv_abap_fieldname = 'TZONE' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Dayst' iv_abap_fieldname = 'DAYST' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Ftype' iv_abap_fieldname = 'FTYPE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Appli' iv_abap_fieldname = 'APPLI' ).
    lo_prop->set_type_edm_binary( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Fdayw' iv_abap_fieldname = 'FDAYW' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Ccurs' iv_abap_fieldname = 'CCURS' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Ccurt' iv_abap_fieldname = 'CCURT' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Debug' iv_abap_fieldname = 'DEBUG' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Ctype' iv_abap_fieldname = 'CTYPE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Input' iv_abap_fieldname = 'INPUT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Langu' iv_abap_fieldname = 'LANGU' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Modno' iv_abap_fieldname = 'MODNO' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Batch' iv_abap_fieldname = 'BATCH' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Binpt' iv_abap_fieldname = 'BINPT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Calld' iv_abap_fieldname = 'CALLD' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Dynnr' iv_abap_fieldname = 'DYNNR' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Dyngr' iv_abap_fieldname = 'DYNGR' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Newpa' iv_abap_fieldname = 'NEWPA' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Pri40' iv_abap_fieldname = 'PRI40' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Rstrt' iv_abap_fieldname = 'RSTRT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Wtitl' iv_abap_fieldname = 'WTITL' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Cpage' iv_abap_fieldname = 'CPAGE' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Dbnam' iv_abap_fieldname = 'DBNAM' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Mandt' iv_abap_fieldname = 'MANDT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Prefx' iv_abap_fieldname = 'PREFX' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Fmkey' iv_abap_fieldname = 'FMKEY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Pexpi' iv_abap_fieldname = 'PEXPI' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Prini' iv_abap_fieldname = 'PRINI' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Primm' iv_abap_fieldname = 'PRIMM' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Prrel' iv_abap_fieldname = 'PRREL' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Playo' iv_abap_fieldname = 'PLAYO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Prbig' iv_abap_fieldname = 'PRBIG' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Playp' iv_abap_fieldname = 'PLAYP' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Prnew' iv_abap_fieldname = 'PRNEW' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Prlog' iv_abap_fieldname = 'PRLOG' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Pdest' iv_abap_fieldname = 'PDEST' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Plist' iv_abap_fieldname = 'PLIST' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Pauth' iv_abap_fieldname = 'PAUTH' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Prdsn' iv_abap_fieldname = 'PRDSN' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Pnwpa' iv_abap_fieldname = 'PNWPA' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Callr' iv_abap_fieldname = 'CALLR' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Repi2' iv_abap_fieldname = 'REPI2' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Rtitl' iv_abap_fieldname = 'RTITL' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Prrec' iv_abap_fieldname = 'PRREC' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Prtxt' iv_abap_fieldname = 'PRTXT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Prabt' iv_abap_fieldname = 'PRABT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Lpass' iv_abap_fieldname = 'LPASS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Nrpag' iv_abap_fieldname = 'NRPAG' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Paart' iv_abap_fieldname = 'PAART' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Prcop' iv_abap_fieldname = 'PRCOP' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Batzs' iv_abap_fieldname = 'BATZS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Bspld' iv_abap_fieldname = 'BSPLD' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Brep4' iv_abap_fieldname = 'BREP4' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Batzo' iv_abap_fieldname = 'BATZO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Batzd' iv_abap_fieldname = 'BATZD' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Batzw' iv_abap_fieldname = 'BATZW' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Batzm' iv_abap_fieldname = 'BATZM' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Ctabl' iv_abap_fieldname = 'CTABL' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Dbsys' iv_abap_fieldname = 'DBSYS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Dcsys' iv_abap_fieldname = 'DCSYS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Macdb' iv_abap_fieldname = 'MACDB' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Sysid' iv_abap_fieldname = 'SYSID' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Opsys' iv_abap_fieldname = 'OPSYS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Pfkey' iv_abap_fieldname = 'PFKEY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Saprl' iv_abap_fieldname = 'SAPRL' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Tcode' iv_abap_fieldname = 'TCODE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Ucomm' iv_abap_fieldname = 'UCOMM' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Cfwae' iv_abap_fieldname = 'CFWAE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Chwae' iv_abap_fieldname = 'CHWAE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Spono' iv_abap_fieldname = 'SPONO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Sponr' iv_abap_fieldname = 'SPONR' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Waers' iv_abap_fieldname = 'WAERS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Cdate' iv_abap_fieldname = 'CDATE' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Datum' iv_abap_fieldname = 'DATUM' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Slset' iv_abap_fieldname = 'SLSET' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Subty' iv_abap_fieldname = 'SUBTY' ).
    lo_prop->set_type_edm_binary( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Subcs' iv_abap_fieldname = 'SUBCS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Group' iv_abap_fieldname = 'GROUP' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Ffile' iv_abap_fieldname = 'FFILE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Uzeit' iv_abap_fieldname = 'UZEIT' ).
    lo_prop->set_type_edm_time( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Dsnam' iv_abap_fieldname = 'DSNAM' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Tabid' iv_abap_fieldname = 'TABID' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Tfdsn' iv_abap_fieldname = 'TFDSN' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Uname' iv_abap_fieldname = 'UNAME' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Lstat' iv_abap_fieldname = 'LSTAT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Abcde' iv_abap_fieldname = 'ABCDE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Marky' iv_abap_fieldname = 'MARKY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Sfnam' iv_abap_fieldname = 'SFNAM' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Tname' iv_abap_fieldname = 'TNAME' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Msgli' iv_abap_fieldname = 'MSGLI' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Title' iv_abap_fieldname = 'TITLE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Entry' iv_abap_fieldname = 'ENTRY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Lisel' iv_abap_fieldname = 'LISEL' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Uline' iv_abap_fieldname = 'ULINE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Xcode' iv_abap_fieldname = 'XCODE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Cprog' iv_abap_fieldname = 'CPROG' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Xprog' iv_abap_fieldname = 'XPROG' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Xform' iv_abap_fieldname = 'XFORM' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Ldbpg' iv_abap_fieldname = 'LDBPG' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Tvar0' iv_abap_fieldname = 'TVAR0' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Tvar1' iv_abap_fieldname = 'TVAR1' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Tvar2' iv_abap_fieldname = 'TVAR2' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Tvar3' iv_abap_fieldname = 'TVAR3' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Tvar4' iv_abap_fieldname = 'TVAR4' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Tvar5' iv_abap_fieldname = 'TVAR5' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Tvar6' iv_abap_fieldname = 'TVAR6' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Tvar7' iv_abap_fieldname = 'TVAR7' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Tvar8' iv_abap_fieldname = 'TVAR8' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Tvar9' iv_abap_fieldname = 'TVAR9' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Msgid' iv_abap_fieldname = 'MSGID' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Msgty' iv_abap_fieldname = 'MSGTY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Msgno' iv_abap_fieldname = 'MSGNO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Msgv1' iv_abap_fieldname = 'MSGV1' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Msgv2' iv_abap_fieldname = 'MSGV2' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Msgv3' iv_abap_fieldname = 'MSGV3' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Msgv4' iv_abap_fieldname = 'MSGV4' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Oncom' iv_abap_fieldname = 'ONCOM' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Vline' iv_abap_fieldname = 'VLINE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Winsl' iv_abap_fieldname = 'WINSL' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Staco' iv_abap_fieldname = 'STACO' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Staro' iv_abap_fieldname = 'STARO' ).
    lo_prop->set_type_edm_int32( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Datar' iv_abap_fieldname = 'DATAR' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Host' iv_abap_fieldname = 'HOST' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Locdb' iv_abap_fieldname = 'LOCDB' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Locop' iv_abap_fieldname = 'LOCOP' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Datlo' iv_abap_fieldname = 'DATLO' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Timlo' iv_abap_fieldname = 'TIMLO' ).
    lo_prop->set_type_edm_time( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Zonlo' iv_abap_fieldname = 'ZONLO' ).
    lo_prop->set_type_edm_string( ).
    model->create_entity_set( iv_entity_set_name = 'ArchiveConnectionSet' iv_entity_type_name = 'ArchiveConnection' ).

    " --- FunctionImport DocumentCreate (BAPI_DOCUMENT_CREATE2) ---
    lo_action = model->create_action( iv_action_name = 'DocumentCreate' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'CadMode' iv_abap_fieldname = 'CAD_MODE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Defaultclass' iv_abap_fieldname = 'DEFAULTCLASS' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Docbomchangenumber' iv_abap_fieldname = 'DOCBOMCHANGENUMBER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Docbomrevisionlevel' iv_abap_fieldname = 'DOCBOMREVISIONLEVEL' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Docbomvalidfrom' iv_abap_fieldname = 'DOCBOMVALIDFROM' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Documentdata' iv_abap_fieldname = 'DOCUMENTDATA' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Hostname' iv_abap_fieldname = 'HOSTNAME' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'PfFtpDest' iv_abap_fieldname = 'PF_FTP_DEST' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'PfHttpDest' iv_abap_fieldname = 'PF_HTTP_DEST' )->set_type_edm_string( ).

    " --- FunctionImport DocumentCheckin (BAPI_DOCUMENT_CHECKIN2) ---
    lo_action = model->create_action( iv_action_name = 'DocumentCheckin' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'Aennr' iv_abap_fieldname = 'AENNR' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Documentnumber' iv_abap_fieldname = 'DOCUMENTNUMBER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Documentpart' iv_abap_fieldname = 'DOCUMENTPART' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Documenttype' iv_abap_fieldname = 'DOCUMENTTYPE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Documentversion' iv_abap_fieldname = 'DOCUMENTVERSION' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Hostname' iv_abap_fieldname = 'HOSTNAME' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'PfFtpDest' iv_abap_fieldname = 'PF_FTP_DEST' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'PfHttpDest' iv_abap_fieldname = 'PF_HTTP_DEST' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Revlevel' iv_abap_fieldname = 'REVLEVEL' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Statusextern' iv_abap_fieldname = 'STATUSEXTERN' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Statusintern' iv_abap_fieldname = 'STATUSINTERN' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Statuslog' iv_abap_fieldname = 'STATUSLOG' )->set_type_edm_string( ).

    " --- FunctionImport DocumentCheckout (BAPI_DOCUMENT_CHECKOUTVIEW2) ---
    lo_action = model->create_action( iv_action_name = 'DocumentCheckout' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'Docbomchangenumber' iv_abap_fieldname = 'DOCBOMCHANGENUMBER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Docbomrevisionlevel' iv_abap_fieldname = 'DOCBOMREVISIONLEVEL' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Docbomvalidfrom' iv_abap_fieldname = 'DOCBOMVALIDFROM' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Documentfile' iv_abap_fieldname = 'DOCUMENTFILE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Documentnumber' iv_abap_fieldname = 'DOCUMENTNUMBER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Documentpart' iv_abap_fieldname = 'DOCUMENTPART' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Documenttype' iv_abap_fieldname = 'DOCUMENTTYPE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Documentversion' iv_abap_fieldname = 'DOCUMENTVERSION' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Getcomponents' iv_abap_fieldname = 'GETCOMPONENTS' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Getheader' iv_abap_fieldname = 'GETHEADER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Getstructure' iv_abap_fieldname = 'GETSTRUCTURE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Hostname' iv_abap_fieldname = 'HOSTNAME' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Originalpath' iv_abap_fieldname = 'ORIGINALPATH' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'PfFtpDest' iv_abap_fieldname = 'PF_FTP_DEST' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'PfHttpDest' iv_abap_fieldname = 'PF_HTTP_DEST' )->set_type_edm_string( ).

    " --- FunctionImport DocumentChange (BAPI_DOCUMENT_CHANGE2) ---
    lo_action = model->create_action( iv_action_name = 'DocumentChange' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'AcceptEmptyBom' iv_abap_fieldname = 'ACCEPT_EMPTY_BOM' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'CadMode' iv_abap_fieldname = 'CAD_MODE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Docbomchangenumber' iv_abap_fieldname = 'DOCBOMCHANGENUMBER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Docbomrevisionlevel' iv_abap_fieldname = 'DOCBOMREVISIONLEVEL' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Docbomvalidfrom' iv_abap_fieldname = 'DOCBOMVALIDFROM' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Documentdata' iv_abap_fieldname = 'DOCUMENTDATA' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Documentdatax' iv_abap_fieldname = 'DOCUMENTDATAX' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Documentnumber' iv_abap_fieldname = 'DOCUMENTNUMBER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Documentpart' iv_abap_fieldname = 'DOCUMENTPART' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Documenttype' iv_abap_fieldname = 'DOCUMENTTYPE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Documentversion' iv_abap_fieldname = 'DOCUMENTVERSION' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Hostname' iv_abap_fieldname = 'HOSTNAME' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'PfFtpDest' iv_abap_fieldname = 'PF_FTP_DEST' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'PfHttpDest' iv_abap_fieldname = 'PF_HTTP_DEST' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Sendcompletebom' iv_abap_fieldname = 'SENDCOMPLETEBOM' )->set_type_edm_string( ).

    " --- FunctionImport DocumentDelete (BAPI_DOCUMENT_DELETE) ---
    lo_action = model->create_action( iv_action_name = 'DocumentDelete' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'Documentnumber' iv_abap_fieldname = 'DOCUMENTNUMBER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Documentpart' iv_abap_fieldname = 'DOCUMENTPART' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Documenttype' iv_abap_fieldname = 'DOCUMENTTYPE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Documentversion' iv_abap_fieldname = 'DOCUMENTVERSION' )->set_type_edm_string( ).

    " --- FunctionImport GosAttachmentCreate (BDS_BUSINESSDOCUMENT_CREATEF) ---
    lo_action = model->create_action( iv_action_name = 'GosAttachmentCreate' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'Classname' iv_abap_fieldname = 'CLASSNAME' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Classtype' iv_abap_fieldname = 'CLASSTYPE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Client' iv_abap_fieldname = 'CLIENT' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'LogicalSystem' iv_abap_fieldname = 'LOGICAL_SYSTEM' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'ObjectKey' iv_abap_fieldname = 'OBJECT_KEY' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'VscanProfile' iv_abap_fieldname = 'VSCAN_PROFILE' )->set_type_edm_string( ).

    " --- FunctionImport GosAttachmentDelete (BDS_BUSINESSDOCUMENT_DELETE) ---
    lo_action = model->create_action( iv_action_name = 'GosAttachmentDelete' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'Classname' iv_abap_fieldname = 'CLASSNAME' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Classtype' iv_abap_fieldname = 'CLASSTYPE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Client' iv_abap_fieldname = 'CLIENT' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'LogicalSystem' iv_abap_fieldname = 'LOGICAL_SYSTEM' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'ObjectKey' iv_abap_fieldname = 'OBJECT_KEY' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'XForceDelete' iv_abap_fieldname = 'X_FORCE_DELETE' )->set_type_edm_string( ).

    " --- FunctionImport SapofficeObjectInsert (SO_OBJECT_INSERT) ---
    lo_action = model->create_action( iv_action_name = 'SapofficeObjectInsert' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'FolderId' iv_abap_fieldname = 'FOLDER_ID' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'ObjectFlChange' iv_abap_fieldname = 'OBJECT_FL_CHANGE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'ObjectHdChange' iv_abap_fieldname = 'OBJECT_HD_CHANGE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'ObjectType' iv_abap_fieldname = 'OBJECT_TYPE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'OriginatorId' iv_abap_fieldname = 'ORIGINATOR_ID' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Owner' iv_abap_fieldname = 'OWNER' )->set_type_edm_string( ).

    " --- FunctionImport ArchiveCreateFromTable (ARCHIVOBJECT_CREATE_TABLE) ---
    lo_action = model->create_action( iv_action_name = 'ArchiveCreateFromTable' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'ArchivId' iv_abap_fieldname = 'ARCHIV_ID' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'ArcDocId' iv_abap_fieldname = 'ARC_DOC_ID' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Compid' iv_abap_fieldname = 'COMPID' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'DocumentType' iv_abap_fieldname = 'DOCUMENT_TYPE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Length' iv_abap_fieldname = 'LENGTH' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Signature' iv_abap_fieldname = 'SIGNATURE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'VscanProfile' iv_abap_fieldname = 'VSCAN_PROFILE' )->set_type_edm_string( ).

    " --- FunctionImport ArchiveCreateFromFile (ARCHIVOBJECT_CREATE_FILE) ---
    lo_action = model->create_action( iv_action_name = 'ArchiveCreateFromFile' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'ArchivId' iv_abap_fieldname = 'ARCHIV_ID' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'DocumentType' iv_abap_fieldname = 'DOCUMENT_TYPE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Path' iv_abap_fieldname = 'PATH' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'VscanProfile' iv_abap_fieldname = 'VSCAN_PROFILE' )->set_type_edm_string( ).

    " --- FunctionImport ArchiveDelete (ARCHIVOBJECT_DELETE) ---
    lo_action = model->create_action( iv_action_name = 'ArchiveDelete' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'ArchivDocId' iv_abap_fieldname = 'ARCHIV_DOC_ID' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'ArchivId' iv_abap_fieldname = 'ARCHIV_ID' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'ArDate' iv_abap_fieldname = 'AR_DATE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'ArObject' iv_abap_fieldname = 'AR_OBJECT' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Compid' iv_abap_fieldname = 'COMPID' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'DelDate' iv_abap_fieldname = 'DEL_DATE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'DocType' iv_abap_fieldname = 'DOC_TYPE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'ObjectId' iv_abap_fieldname = 'OBJECT_ID' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'SapObject' iv_abap_fieldname = 'SAP_OBJECT' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Sign' iv_abap_fieldname = 'SIGN' )->set_type_edm_string( ).

    " --- FunctionImport ArchiveConnectionInsert (ARCHIV_CONNECTION_INSERT) ---
    lo_action = model->create_action( iv_action_name = 'ArchiveConnectionInsert' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'ArchivId' iv_abap_fieldname = 'ARCHIV_ID' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'ArcDocId' iv_abap_fieldname = 'ARC_DOC_ID' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'ArDate' iv_abap_fieldname = 'AR_DATE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'ArObject' iv_abap_fieldname = 'AR_OBJECT' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Barcode' iv_abap_fieldname = 'BARCODE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Creator' iv_abap_fieldname = 'CREATOR' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'DelDate' iv_abap_fieldname = 'DEL_DATE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Descr' iv_abap_fieldname = 'DESCR' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'DocType' iv_abap_fieldname = 'DOC_TYPE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Filename' iv_abap_fieldname = 'FILENAME' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Mandant' iv_abap_fieldname = 'MANDANT' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'ObjectId' iv_abap_fieldname = 'OBJECT_ID' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'SapObject' iv_abap_fieldname = 'SAP_OBJECT' )->set_type_edm_string( ).

  ENDMETHOD.
ENDCLASS.
