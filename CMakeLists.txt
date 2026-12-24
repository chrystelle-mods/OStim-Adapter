cmake_minimum_required(VERSION 3.21)

project(
    OStimAdapter
    VERSION 1.0.2
    DESCRIPTION "OStim API for SexLab users"
    LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

set(BUILD_TESTS OFF CACHE BOOL "" FORCE)
set(COMMONLIB_DIR "D:/Development/CommonLibSSE-NG" CACHE PATH "CommonLibSSE-NG source")
add_subdirectory("${COMMONLIB_DIR}" CommonLibSSE EXCLUDE_FROM_ALL)
include("${COMMONLIB_DIR}/cmake/CommonLibSSE.cmake")

set(MOD_FOLDER "C:/Steam/steamapps/common/Skyrim Special Edition/ModOrganizer Data/mods/OStim Adapter")
option(OSTIM_ADAPTER_DIAGNOSTIC "Log every SexLab event and relayed scene; not deployed to the mod folder" OFF)
if(OSTIM_ADAPTER_DIAGNOSTIC)
    set(MOD_FOLDER "${CMAKE_CURRENT_SOURCE_DIR}/build/diagnostic")
endif()
set(TRANSLATION_FILE "${CMAKE_CURRENT_SOURCE_DIR}/data/SKSE/Plugins/OStimAdapter/translation.json")

file(GLOB_RECURSE sources CONFIGURE_DEPENDS src/*.cpp src/*.h)

add_commonlibsse_plugin(
    OStim
    NAME "OStim"
    VERSION 7.5.2.1
    USE_ADDRESS_LIBRARY
    SOURCES ${sources})

target_include_directories(OStim PRIVATE
    ${CMAKE_CURRENT_SOURCE_DIR}/src
    ${CMAKE_CURRENT_SOURCE_DIR}/extern/OStim)
target_compile_features(OStim PRIVATE cxx_std_23)
set_source_files_properties(src/ostim/main.cpp PROPERTIES COMPILE_DEFINITIONS "ADAPTER_VERSION=\"${PROJECT_VERSION}\"")
target_compile_definitions(OStim PRIVATE _ITERATOR_DEBUG_LEVEL=0 $<$<CONFIG:Release,RelWithDebInfo>:NDEBUG> $<$<BOOL:${OSTIM_ADAPTER_DIAGNOSTIC}>:OSTIM_ADAPTER_DIAGNOSTIC>)
target_compile_options(OStim PRIVATE /Zc:preprocessor /Zc:enumTypes /Zc:templateScope /utf-8 /external:W0 /bigobj)
target_precompile_headers(OStim PRIVATE src/common/PCH.h)

add_custom_command(
    TARGET OStim
    POST_BUILD
    COMMAND "${CMAKE_COMMAND}" -E make_directory "${MOD_FOLDER}/SKSE/Plugins/OStimAdapter"
    COMMAND "${CMAKE_COMMAND}" -E copy_if_different "$<TARGET_FILE:OStim>" "${MOD_FOLDER}/SKSE/Plugins/$<TARGET_FILE_NAME:OStim>"
    COMMAND "${CMAKE_COMMAND}" -E copy_if_different "${TRANSLATION_FILE}" "${MOD_FOLDER}/SKSE/Plugins/OStimAdapter/translation.json"
    VERBATIM)
