# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v3

EAPI="9"

inherit desktop

DESCRIPTION="PDFsam, a desktop application to split, merge, mix, rotate PDF files and extract pages"
HOMEPAGE="https://github.com/torakiki/pdfsam"
SRC_URI="https://github.com/torakiki/pdfsam/releases/download/v6.0.11/pdfsam-basic-${PV}-linux-x64.tar.gz -> ${P}.tar.gz"
S=${WORKDIR}/pdfsam-basic-${PV}-linux-x64

LICENSE="AGPL-3.0 license"
SLOT="0"
KEYWORDS="~amd64"

RESTRICT="network-sandbox"

BDEPEND="
    net-misc/curl
"

src_unpack() {
	unpack ${P}.tar.gz
}

src_install() {
	make_desktop_entry "/opt/pdfsam/bin/pdfsam.sh --enable-native-access=javafx.graphics" -d "pdfsam" -n "PDFsam" -c "Office" -C "Modify pdf" -i "pdfsam.png" -e "Terminal=false"

	curl "https://github.com/torakiki/pdfsam/blob/master/pdfsam-basic/src/main/resources/images/basic/512x512.png" -o pdfsam.png

	newicon -s 512 ${S}/pdfsam.png pdfsam.png

	local DESTDIR="/opt/pdfsam"
	exeinto "${DESTDIR}/bin"
	doexe "${S}/bin/pdfsam.sh"
	insinto "${DESTDIR}"
	doins -r "${S}/doc" "${S}/lib" "${S}/runtime"
	doins LICENSE.txt splash.png
	insopts -m0755
}

