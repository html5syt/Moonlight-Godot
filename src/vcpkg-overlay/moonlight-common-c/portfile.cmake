vcpkg_check_linkage(ONLY_STATIC_LIBRARY)
# Download the moonlight-common-c source code
vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO moonlight-stream/moonlight-common-c
    REF 44e770af3c04c440bca21856785bde3e936bf163
    SHA512 432c39f04cb845917a84589de51ec38e03206ff00468cefaad8c10675f9bf75f93e86ff5f1786c8b383e88e8684be211fac645747c417881c131f01052b3a20d
    HEAD_REF master
)

vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH_LIBENET
    REPO cgutman/enet
    REF dc2b340ad5014bdda041b331a118410569475e04
    SHA512 b713278df972a6ece3f7e32e33ac85c453e3323bf3d7168b35d8e8c9637d931cc1b1358c3839e371cc648d9a0725a2752c675b34afa56b1c8b604834ca8d698b
    HEAD_REF moonlight
)

vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH_NANORS
    REPO sleepybishop/nanors
    REF 5c1685d972b1b8c9d1d11891d13b446b38d37415
    SHA512 78325a876932a73a65147e632385558b409159614a82a6e25647a735720b074b0f117b9a33ae79be73edb32fbdfa44e7095f6ab75ce63548d87f44733b5c36bc
    HEAD_REF master
)

file(COPY "${SOURCE_PATH_LIBENET}/" DESTINATION "${SOURCE_PATH}/enet")
file(COPY "${SOURCE_PATH_NANORS}/" DESTINATION "${SOURCE_PATH}/nanors")

vcpkg_apply_patches(
    SOURCE_PATH ${SOURCE_PATH}
    PATCHES
        0001-add-install-rules.patch
)

set(BUILD_SHARED_LIBS OFF)  # 强制构建静态库

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
    OPTIONS
        -DBUILD_SHARED_LIBS=OFF  # 传递给CMake
        -DUSE_MBEDTLS=OFF        # 使用OpenSSL（vcpkg默认）
)

vcpkg_cmake_install()
vcpkg_cmake_config_fixup(PACKAGE_NAME moonlight-common-c)
vcpkg_copy_pdbs()
vcpkg_fixup_pkgconfig()  # 修复pkg-config文件

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include")
vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE.txt")