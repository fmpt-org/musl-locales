cmake_minimum_required(VERSION 3.20)
project(musl-locales C)

option(LOCALE_PROFILE "Install profile file setting the MUSL_LOCPATH environment variable" ON)

include(GNUInstallDirs)
include(cmake/Translations.cmake)
find_package(Intl REQUIRED)
find_program(MSGFMT_EXECUTABLE NAMES msgfmt REQUIRED)

set(GETTEXT_PACKAGE "musl-locales")
set(MUSL_LOCPATH i18n/locales/musl CACHE STRING "Locale directory relative to the data root")

add_executable(locale locale.c categories.c)
target_compile_definitions(locale PRIVATE
  GETTEXT_PACKAGE="${GETTEXT_PACKAGE}"
  LOCALEDIR="${CMAKE_INSTALL_FULL_DATAROOTDIR}/locale")
target_compile_options(locale PRIVATE -std=c23)
target_link_libraries(locale PRIVATE Intl::Intl)
install(TARGETS locale RUNTIME DESTINATION "${CMAKE_INSTALL_BINDIR}")

if(LOCALE_PROFILE)
  configure_file(locale.in 00locale.sh)
  install(PROGRAMS "${CMAKE_CURRENT_BINARY_DIR}/00locale.sh"
    DESTINATION "${CMAKE_INSTALL_FULL_SYSCONFDIR}/profile.d")
endif()

add_subdirectory(po)
add_subdirectory(musl-po)
