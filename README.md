# musl-locales for NeveLinux

This package provides `locale(1)` and UTF-8 locale catalogs for NeveLinux.
It originated as a fork of [Adélie Linux's musl-locales](https://git.adelielinux.org/adelie/musl-locales),
originally developed by Konstantin Pugin and maintained at Adélie by A. Wilcox.

## Set your locale

On NeveLinux, run `setup-locale it_IT.UTF-8` as root and log in again.
Use `locale -a` to list the installed locales and `locale -k d_fmt` to inspect the date format.

NeveLinux's musl loads the libc catalogs from `/usr/share/i18n/locales/musl` when `MUSL_LOCPATH` is unset.
The catalogs provide translated date and time strings and libc messages.
Sorting, numeric formats and monetary formats retain musl 1.2.6's built-in behavior.

## Build

Build on a musl system with CMake 3.20 or newer, Ninja, a compiler with C23 support and `msgfmt`.
On NeveLinux, gettext support comes from musl itself.

```sh
cmake -S . -B build -G Ninja -DCMAKE_INSTALL_PREFIX=/usr -DLOCALE_PROFILE=OFF
cmake --build build
DESTDIR="$PWD/stage" cmake --install build
```

The staging tree is under `stage/`. For a system installation on NeveLinux, run
`cmake --install build` as root without `DESTDIR`.

## Translate

- [`musl-po/`](musl-po/) contains the libc catalogs for musl 1.2.6.
- [`po/`](po/) contains the messages printed by `locale(1)`. Use
  `cmake --build build --target pot` with `xgettext` and `msgmerge` installed to regenerate its template.

All 18 locales share the same 232 libc message keys. Missing translations fall back
to the English strings supplied by musl. [GitHub Actions](.github/workflows/ci.yml)
checks both sets of catalogs and builds and tests the installed command with musl 1.2.6.

## License

The `locale(1)` code is [LGPL-3.0-only](LICENSE). The translations are
[MIT-licensed](LICENSE.MIT).
