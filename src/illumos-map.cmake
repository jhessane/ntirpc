set(map "${PROJECT_BINARY_DIR}/libntirpc.map")
set(absent
  _gss_authenticate __rpc_address_set_length __rpc_nconf2fd __rpc_nconf2fd_flags _authenticate
  cbc_crypt clnt_tli_create endrpcent getrpcbyname getrpcbynumber getrpcent
  setrpcent svc_rqst_evchan_unreg svc_rqst_thrd_run xdrstdio_create)
if(NOT USE_GSS)
  list(APPEND absent _gss_authenticate _svcauth_gss authgss_get_private_data
    authgss_ncreate authgss_ncreate_default authgss_service
    svcauth_gss_acquire_cred svcauth_gss_destroy svcauth_gss_get_principal
    svcauth_gss_import_name svcauth_gss_nextverf svcauth_gss_release_cred
    svcauth_gss_set_status svcauth_gss_set_svc_name xdr_rpc_gss_cred
    xdr_rpc_gss_init_args xdr_rpc_gss_init_res)
endif()
if(NOT USE_TLS)
  list(APPEND absent _svcauth_tls tls_cleanup tls_init xp_tls_close_impl
    xp_tls_recv_impl xp_tls_send_impl xprt_tls_init)
endif()
if(NOT USE_RPC_RDMA)
  list(APPEND absent clnt_rdma_create clnt_rdma_ncreatef rpc_rdma_ncreatef)
endif()

file(READ "${map}" content)
foreach(sym IN LISTS absent)
  string(REGEX REPLACE "\n[ \t]*${sym};" "" content "${content}")
endforeach()

string(REGEX REPLACE "NTIRPC_PRIVATE[ \t]*{[^}]*};" "" content "${content}")
string(REPLACE " _null_auth;" " ntirpc_null_auth;" content "${content}")
file(WRITE "${map}" "${content}")
