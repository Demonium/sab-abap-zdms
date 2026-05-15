*"* ZDMS — OData V2 Data Provider (extension). Generated (phase 2).
*"* Generic dispatch: GET_ENTITYSET over read entities, EXECUTE_ACTION
*"* over write actions. Each branch instantiates the assistance class
*"* (adapter zcl_zdms_<area>) and calls its port method.
CLASS zcl_zgw_dms_dpc_ext DEFINITION
  PUBLIC INHERITING FROM /iwbep/cl_mgw_push_abs_data CREATE PUBLIC.
  PUBLIC SECTION.
    METHODS /iwbep/if_mgw_appl_srv_runtime~get_entityset  REDEFINITION.
    METHODS /iwbep/if_mgw_appl_srv_runtime~execute_action REDEFINITION.
ENDCLASS.

CLASS zcl_zgw_dms_dpc_ext IMPLEMENTATION.

  METHOD /iwbep/if_mgw_appl_srv_runtime~get_entityset.
    DATA lo_archivelink TYPE REF TO zcl_zdms_archivelink.
    DATA lo_dms TYPE REF TO zcl_zdms_dms.
    DATA lo_gos TYPE REF TO zcl_zdms_gos.
    CASE iv_entity_set_name.
      WHEN 'DocumentSet'.
        CREATE OBJECT lo_dms.
        " assistance class: zcl_zdms_dms ; read FM: BAPI_DOCUMENT_GETDETAIL2
        " TODO bind io_tech_request_context (keys/filters/$top) -> adapter params
        " lo_dms->zif_zdms_dms~document_getdetail2( ... ).
        " TODO map adapter result -> copy_data_to_ref( ... et_entityset )
      WHEN 'GosConnectionSet'.
        CREATE OBJECT lo_gos.
        " assistance class: zcl_zdms_gos ; read FM: BDS_GOS_CONNECTIONS_GET
        " TODO bind io_tech_request_context (keys/filters/$top) -> adapter params
        " lo_gos->zif_zdms_gos~bds_gos_connections_get( ... ).
        " TODO map adapter result -> copy_data_to_ref( ... et_entityset )
      WHEN 'GosUrlSet'.
        CREATE OBJECT lo_gos.
        " assistance class: zcl_zdms_gos ; read FM: BDS_BUSINESSDOCUMENT_GET_URL
        " TODO bind io_tech_request_context (keys/filters/$top) -> adapter params
        " lo_gos->zif_zdms_gos~bds_businessdocument_get_url( ... ).
        " TODO map adapter result -> copy_data_to_ref( ... et_entityset )
      WHEN 'ArchiveObjectSet'.
        CREATE OBJECT lo_archivelink.
        " assistance class: zcl_zdms_archivelink ; read FM: ARCHIVOBJECT_GET_TABLE
        " TODO bind io_tech_request_context (keys/filters/$top) -> adapter params
        " lo_archivelink->zif_zdms_archivelink~archivobject_get_table( ... ).
        " TODO map adapter result -> copy_data_to_ref( ... et_entityset )
      WHEN 'ArchiveConnectionSet'.
        CREATE OBJECT lo_archivelink.
        " assistance class: zcl_zdms_archivelink ; read FM: ARCHIV_GET_CONNECTIONS
        " TODO bind io_tech_request_context (keys/filters/$top) -> adapter params
        " lo_archivelink->zif_zdms_archivelink~archiv_get_connections( ... ).
        " TODO map adapter result -> copy_data_to_ref( ... et_entityset )
    ENDCASE.
  ENDMETHOD.

  METHOD /iwbep/if_mgw_appl_srv_runtime~execute_action.
    DATA lo_archivelink TYPE REF TO zcl_zdms_archivelink.
    DATA lo_dms TYPE REF TO zcl_zdms_dms.
    DATA lo_gos TYPE REF TO zcl_zdms_gos.
    CASE iv_action_name.
      WHEN 'DocumentCreate'.
        CREATE OBJECT lo_dms.
        " assistance class: zcl_zdms_dms ; write FM: BAPI_DOCUMENT_CREATE2
        " TODO bind it_parameter -> adapter params
        " lo_dms->zif_zdms_dms~document_create2( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'DocumentCheckin'.
        CREATE OBJECT lo_dms.
        " assistance class: zcl_zdms_dms ; write FM: BAPI_DOCUMENT_CHECKIN2
        " TODO bind it_parameter -> adapter params
        " lo_dms->zif_zdms_dms~document_checkin2( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'DocumentCheckout'.
        CREATE OBJECT lo_dms.
        " assistance class: zcl_zdms_dms ; write FM: BAPI_DOCUMENT_CHECKOUTVIEW2
        " TODO bind it_parameter -> adapter params
        " lo_dms->zif_zdms_dms~document_checkoutview2( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'DocumentChange'.
        CREATE OBJECT lo_dms.
        " assistance class: zcl_zdms_dms ; write FM: BAPI_DOCUMENT_CHANGE2
        " TODO bind it_parameter -> adapter params
        " lo_dms->zif_zdms_dms~document_change2( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'DocumentDelete'.
        CREATE OBJECT lo_dms.
        " assistance class: zcl_zdms_dms ; write FM: BAPI_DOCUMENT_DELETE
        " TODO bind it_parameter -> adapter params
        " lo_dms->zif_zdms_dms~document_delete( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'GosAttachmentCreate'.
        CREATE OBJECT lo_gos.
        " assistance class: zcl_zdms_gos ; write FM: BDS_BUSINESSDOCUMENT_CREATEF
        " TODO bind it_parameter -> adapter params
        " lo_gos->zif_zdms_gos~bds_businessdocument_createf( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'GosAttachmentDelete'.
        CREATE OBJECT lo_gos.
        " assistance class: zcl_zdms_gos ; write FM: BDS_BUSINESSDOCUMENT_DELETE
        " TODO bind it_parameter -> adapter params
        " lo_gos->zif_zdms_gos~bds_businessdocument_delete( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'SapofficeObjectInsert'.
        CREATE OBJECT lo_gos.
        " assistance class: zcl_zdms_gos ; write FM: SO_OBJECT_INSERT
        " TODO bind it_parameter -> adapter params
        " lo_gos->zif_zdms_gos~so_object_insert( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'ArchiveCreateFromTable'.
        CREATE OBJECT lo_archivelink.
        " assistance class: zcl_zdms_archivelink ; write FM: ARCHIVOBJECT_CREATE_TABLE
        " TODO bind it_parameter -> adapter params
        " lo_archivelink->zif_zdms_archivelink~archivobject_create_table( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'ArchiveCreateFromFile'.
        CREATE OBJECT lo_archivelink.
        " assistance class: zcl_zdms_archivelink ; write FM: ARCHIVOBJECT_CREATE_FILE
        " TODO bind it_parameter -> adapter params
        " lo_archivelink->zif_zdms_archivelink~archivobject_create_file( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'ArchiveDelete'.
        CREATE OBJECT lo_archivelink.
        " assistance class: zcl_zdms_archivelink ; write FM: ARCHIVOBJECT_DELETE
        " TODO bind it_parameter -> adapter params
        " lo_archivelink->zif_zdms_archivelink~archivobject_delete( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'ArchiveConnectionInsert'.
        CREATE OBJECT lo_archivelink.
        " assistance class: zcl_zdms_archivelink ; write FM: ARCHIV_CONNECTION_INSERT
        " TODO bind it_parameter -> adapter params
        " lo_archivelink->zif_zdms_archivelink~archiv_connection_insert( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
    ENDCASE.
  ENDMETHOD.

ENDCLASS.
