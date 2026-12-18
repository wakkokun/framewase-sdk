cmake_minimum_required(VERSION 3.14)

include(cmake/prelude.cmake)

project(
    framewase-sdk
    VERSION 0.1.0
    DESCRIPTION "Develop powerful software with limited time and resources."
    HOMEPAGE_URL "https://github.com/wakkokun/framewase-sdk"
    LANGUAGES CXX
)

include(cmake/project-is-top-level.cmake)
include(cmake/variables.cmake)

# ---- Declare library ----

add_library(
    framewase-sdk_lib OBJECT
    source/lib.cpp
)

target_include_directories(
    framewase-sdk_lib ${warning_guard}
    PUBLIC
    "\$<BUILD_INTERFACE:${PROJECT_SOURCE_DIR}/source>"
)

target_compile_features(framewase-sdk_lib PUBLIC cxx_std_17)

# ---- Declare executable ----

add_executable(framewase-sdk_exe source/main.cpp)
add_executable(framewase-sdk::exe ALIAS framewase-sdk_exe)

set_property(TARGET framewase-sdk_exe PROPERTY OUTPUT_NAME framewase-sdk)

target_compile_features(framewase-sdk_exe PRIVATE cxx_std_17)

target_link_libraries(framewase-sdk_exe PRIVATE framewase-sdk_lib)

# ---- Install rules ----

if(NOT CMAKE_SKIP_INSTALL_RULES)
  include(cmake/install-rules.cmake)
endif()

# ---- Developer mode ----

if(NOT framewase-sdk_DEVELOPER_MODE)
  return()
elseif(NOT PROJECT_IS_TOP_LEVEL)
  message(
      AUTHOR_WARNING
      "Developer mode is intended for developers of framewase-sdk"
  )
endif()

include(cmake/dev-mode.cmake)
