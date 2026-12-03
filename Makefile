all := libnd-wts

LDLIBS-libnd-wts := -lxylem -laxil-nd


# macOS ld rejects undefined symbols in shared libs, but WARN needs
# stllog: an engine-provided function pointer resolved at dlopen (Linux
# allows this by default). dynamic_lookup is the Darwin equivalent.
LDFLAGS-libnd-wts-Darwin += -undefined dynamic_lookup
LDLIBS-libnd-wts-Windows := -lstele
LDFLAGS-libnd-wts-Windows := -Wl,--export-all-symbols
FOLDER := nd

-include ttypt/include.mk
