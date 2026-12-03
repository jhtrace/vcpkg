vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO jhtrace/uni-algo
    REF "v${VERSION}"
    SHA512 a0663c9e80b9868957f5075cfa312bbc6be05d0e5baa8a3702cf3ce393012697ae674693a11bfe9a22aeb9d1185ebd93575049ab178b50cdacf3941840f711d3
    HEAD_REF main
)

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
    OPTIONS
        -DUNI_ALGO_INSTALL=ON
)

vcpkg_cmake_install()

vcpkg_cmake_config_fixup(NO_PREFIX_CORRECTION)

vcpkg_copy_pdbs()

if(VCPKG_TARGET_IS_WINDOWS AND VCPKG_LIBRARY_LINKAGE STREQUAL "dynamic")
    vcpkg_replace_string("${CURRENT_PACKAGES_DIR}/include/uni_algo/config.h"
        "//#define UNI_ALGO_DLL_IMPORT"
        "#ifndef UNI_ALGO_DLL_IMPORT\n#define UNI_ALGO_DLL_IMPORT\n#endif")
endif()

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include")

vcpkg_download_distfile(UNICODE_LICENSE
    URLS "https://raw.githubusercontent.com/unicode-org/icu/b674817ec61e36f3e3604f463e3723c6a3f5e62c/LICENSE"
    FILENAME "unicode-icu-b674817ec61e36f3e3604f463e3723c6a3f5e62c-LICENSE"
    SHA512 81de58af3e0e877a552795046939e635fdee2808fd0916e0f61c48946c7985015317aa5de96e9738d2dc3fe9a984bd812672f4a611368a8acdfb3dd86a810a8e
)
file(READ "${UNICODE_LICENSE}" unicode_license)
string(FIND "${unicode_license}" "\n----------------------------------------------------------------------" unicode_license_end)
if(unicode_license_end EQUAL -1)
    message(FATAL_ERROR "Could not find the end of the Unicode license notice")
endif()
string(SUBSTRING "${unicode_license}" 0 ${unicode_license_end} unicode_license)
file(WRITE "${CURRENT_BUILDTREES_DIR}/unicode-license.txt" "${unicode_license}\n")
vcpkg_install_copyright(FILE_LIST
    "${SOURCE_PATH}/LICENSE.md"
    "${SOURCE_PATH}/include/uni_algo/impl/data/LICENSE.txt"
    "${CURRENT_BUILDTREES_DIR}/unicode-license.txt"
)
file(INSTALL "${CMAKE_CURRENT_LIST_DIR}/usage" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}")
