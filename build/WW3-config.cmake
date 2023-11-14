
####### Expanded from @PACKAGE_INIT@ by configure_package_config_file() #######
####### Any changes to this file will be overwritten by the next CMake run ####
####### The input file was WW3-package-config.cmake.in                            ########

get_filename_component(PACKAGE_PREFIX_DIR "${CMAKE_CURRENT_LIST_DIR}/../../../" ABSOLUTE)

macro(set_and_check _var _file)
  set(${_var} "${_file}")
  if(NOT EXISTS "${_file}")
    message(FATAL_ERROR "File or directory ${_file} referenced by variable ${_var} does not exist !")
  endif()
endmacro()

macro(check_required_components _NAME)
  foreach(comp ${${_NAME}_FIND_COMPONENTS})
    if(NOT ${_NAME}_${comp}_FOUND)
      if(${_NAME}_FIND_REQUIRED_${comp})
        set(${_NAME}_FOUND FALSE)
      endif()
    endif()
  endforeach()
endmacro()

####################################################################################

#WW3-config.cmake
#
# Imported interface targets provided:
#  * WW3::WW3_4 - real32 library target
#  * WW3::WW3_d - mixed library target

# Include targets file.  This will create IMPORTED target WW3
include("${CMAKE_CURRENT_LIST_DIR}/WW3-targets.cmake")

include(CMakeFindDependencyMacro)

#find_dependency(PNG)
#find_dependency(bacio)

#get_target_property(WW3_BUILD_TYPES WW3::WW3_4 IMPORTED_CONFIGURATIONS)

#check_required_components("WW3")

#get_target_property(location WW3::WW3_4 LOCATION)
#message(STATUS "Found WW3: ${location} (found version \"7.14\")")
