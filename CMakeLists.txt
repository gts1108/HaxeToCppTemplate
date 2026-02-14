cmake_minimum_required(VERSION 3.16)
project(HaxeToCppTemplate)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

file(GLOB_RECURSE HAXE_SRC
    "${CMAKE_CURRENT_SOURCE_DIR}/cppout/*.cpp"   
)

file(GLOB_RECURSE NATIVE_SRC
    "${CMAKE_CURRENT_SOURCE_DIR}/srcCpp/*.cpp"   
)

add_executable(HaxeToCppTemplate 
    ${HAXE_SRC}
    ${NATIVE_SRC}
)
target_include_directories(HaxeToCppTemplate PRIVATE 
    ${CMAKE_CURRENT_SOURCE_DIR}/cppout
    ${CMAKE_CURRENT_SOURCE_DIR}/cppout/include
    ${CMAKE_CURRENT_SOURCE_DIR}/srcCpp
)