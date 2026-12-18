install(
    TARGETS framewase-sdk_exe
    RUNTIME COMPONENT framewase-sdk_Runtime
)

if(PROJECT_IS_TOP_LEVEL)
  include(CPack)
endif()
