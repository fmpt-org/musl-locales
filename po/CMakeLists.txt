compile_translations(i18n .mo)
foreach(catalog IN LISTS CATALOG_OUTPUTS)
  get_filename_component(language "${catalog}" NAME_WE)
  install(FILES "${catalog}"
    DESTINATION "${CMAKE_INSTALL_DATAROOTDIR}/locale/${language}/LC_MESSAGES"
    RENAME "${GETTEXT_PACKAGE}.mo"
    COMPONENT bin)
endforeach()

find_program(XGETTEXT_EXECUTABLE NAMES xgettext)
find_program(MSGMERGE_EXECUTABLE NAMES msgmerge)
if(XGETTEXT_EXECUTABLE AND MSGMERGE_EXECUTABLE)
  set(extracted_pot "${PROJECT_BINARY_DIR}/CMakeFiles/musl-locales.pot")
  add_custom_target(pot
    COMMAND "${XGETTEXT_EXECUTABLE}" --from-code=UTF-8 --keyword=gettext
      --output "${extracted_pot}" locale.c
    COMMAND "${MSGMERGE_EXECUTABLE}" --update --backup=none --no-fuzzy-matching
      po/musl-locales.pot "${extracted_pot}"
    WORKING_DIRECTORY "${PROJECT_SOURCE_DIR}"
    VERBATIM)
endif()
