# Translation build logic originally from Marlin.

function(compile_translations target suffix)
  file(GLOB sources CONFIGURE_DEPENDS "${CMAKE_CURRENT_SOURCE_DIR}/*.po")
  foreach(source IN LISTS sources)
    get_filename_component(language "${source}" NAME_WE)
    set(output "${CMAKE_CURRENT_BINARY_DIR}/${language}${suffix}")
    add_custom_command(
      OUTPUT "${output}"
      COMMAND "${MSGFMT_EXECUTABLE}" -o "${output}" "${source}"
      DEPENDS "${source}"
      VERBATIM)
    list(APPEND outputs "${output}")
  endforeach()
  add_custom_target("${target}" ALL DEPENDS ${outputs})
  set(CATALOG_OUTPUTS "${outputs}" PARENT_SCOPE)
endfunction()
