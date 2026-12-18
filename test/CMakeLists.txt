# Parent project does not export its library target, so this CML implicitly
# depends on being added from it, i.e. the testing is done only from the build
# tree and is not feasible from an install location

project(framewase-sdkTests LANGUAGES CXX)

# ---- Tests ----

add_executable(framewase-sdk_test source/framewase-sdk_test.cpp)
target_link_libraries(framewase-sdk_test PRIVATE framewase-sdk_lib)
target_compile_features(framewase-sdk_test PRIVATE cxx_std_17)

add_test(NAME framewase-sdk_test COMMAND framewase-sdk_test)

# ---- End-of-file commands ----

add_folders(Test)
