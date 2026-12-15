cmake_minimum_required(VERSION 3.16)

project(src)

set(BUILD_EXAMPLES OFF)
set(BUILD_TOOLS OFF)
set(BUILD_TEST OFF)
set(BUILD_VIEWER OFF)
set(BUILD_EDITOR OFF)
set(BUILD_DX9 OFF)
set(BUILD_DX11 OFF)
set(BUILD_DX12 OFF)
set(USE_XAUDIO2 OFF)
set(USE_DSOUND OFF)
set(USE_OPENAL OFF)
set(NETWORK_ENABLED OFF)

add_subdirectory(Effekseer)
add_subdirectory(lib)

# JNI headers are only needed at compile time. FindJNI requires the AWT library, which is absent
# from headless JDKs, so locate jni.h/jni_md.h directly from JAVA_HOME or the Java installation.
find_package(Java QUIET COMPONENTS Development)

set(_jni_java_home_hints)
if(DEFINED ENV{JAVA_HOME} AND NOT "$ENV{JAVA_HOME}" STREQUAL "")
    list(APPEND _jni_java_home_hints "$ENV{JAVA_HOME}")
endif()
if(Java_JAVA_EXECUTABLE)
    get_filename_component(_jni_java_bin_dir "${Java_JAVA_EXECUTABLE}" DIRECTORY)
    get_filename_component(_jni_java_home_from_java "${_jni_java_bin_dir}" DIRECTORY)
    list(APPEND _jni_java_home_hints "${_jni_java_home_from_java}")
endif()

find_path(JNI_INCLUDE_DIR jni.h
    HINTS ${_jni_java_home_hints}
    PATH_SUFFIXES include)
find_path(JNI_MD_INCLUDE_DIR jni_md.h
    HINTS ${_jni_java_home_hints}
    PATH_SUFFIXES include/linux include/win32 include/darwin)

if(NOT JNI_INCLUDE_DIR OR NOT JNI_MD_INCLUDE_DIR)
    message(FATAL_ERROR "JNI headers (jni.h/jni_md.h) not found. Install a JDK or set JAVA_HOME.")
endif()
set(JNI_INCLUDE_DIRS "${JNI_INCLUDE_DIR}" "${JNI_MD_INCLUDE_DIR}")

add_library(src SHARED
    dll.cpp
    utiil.h
)

target_include_directories(src
    PRIVATE
    ${CMAKE_CURRENT_SOURCE_DIR}
    Effekseer/Dev/Cpp/Effekseer/
    Effekseer/Dev/Cpp/EffekseerRendererGL/
    Effekseer/Dev/Cpp/EffekseerRendererCommon/
    ${JNI_INCLUDE_DIRS}
)

target_compile_features(src PRIVATE cxx_std_17)

target_link_libraries(src
    PRIVATE
    EffekseerRendererGL
    lib
)
