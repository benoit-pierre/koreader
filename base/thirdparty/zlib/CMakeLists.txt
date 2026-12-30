list(APPEND PATCH_FILES cmake_tweaks.patch)

list(APPEND CMAKE_ARGS
    -DCMAKE_TOOLCHAIN_FILE=${CMAKE_TOOLCHAIN_FILE}
    # Project options.
    -DBUILD_TESTING=FALSE
    -DWITH_GTEST=FALSE
    -DZLIB_COMPAT=TRUE
)
if(MONOLIBTIC)
    list(APPEND CMAKE_ARGS -DBUILD_SHARED_LIBS=FALSE)
endif()
if(ANDROID AND CMAKE_SYSTEM_PROCESSOR MATCHES "^(i[3-6]86|x86)")
    list(APPEND CMAKE_ARGS -DWITH_SSE2=FALSE)
endif()

list(APPEND BUILD_CMD COMMAND ninja)

list(APPEND INSTALL_CMD COMMAND ${CMAKE_COMMAND} --install .)

if(NOT MONOLIBTIC)
    append_shared_lib_install_commands(INSTALL_CMD z VERSION 1)
endif()

external_project(
    DOWNLOAD URL ff19c3629c0f2bf3c4a7fb8f96fc28d9
    https://github.com/zlib-ng/zlib-ng/archive/refs/tags/2.4.0-rc2.tar.gz
    PATCH_FILES ${PATCH_FILES}
    CMAKE_ARGS ${CMAKE_ARGS}
    BUILD_COMMAND ${BUILD_CMD}
    INSTALL_COMMAND ${INSTALL_CMD}
)
