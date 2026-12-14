# Add a ptest to makedumpfile to check that it works on the currently-
# running kernel. Unfortunately, while the range of supported versions
# is a static constant within makedumpfile, it's not exposed by any
# options to makedumpfile itself, so we have to provide our own helper
# that uses the parent recipe's makedumpfile.h.

inherit ptest

PTESTS_FAST += "${PN}"

FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI:append = "\
	file://run-ptest \
	file://makedumpfile-is-kernel-supported.c \
"

do_compile_ptest:append() {
	cp ${UNPACKDIR}/makedumpfile-is-kernel-supported.c ${B}/
	${CC} ${CFLAGS} -I${S} -o ${B}/makedumpfile-is-kernel-supported ${B}/makedumpfile-is-kernel-supported.c ${LDFLAGS}
}

do_install_ptest:append() {
	install -m 0755 ${UNPACKDIR}/run-ptest ${D}${PTEST_PATH}
	install -m 0755 ${B}/makedumpfile-is-kernel-supported ${D}${PTEST_PATH}
}

RDEPENDS:${PN}-ptest += " bash "
