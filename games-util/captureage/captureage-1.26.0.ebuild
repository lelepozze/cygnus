EAPI=8

DESCRIPTION="Advanced spectating for Age of Empires II: Definitive Edition"
HOMEPAGE="https://captureage.com/cade"
_archive="CaptureAge-${PV}-x64.nsis.7z"
_source="https://raw.githubusercontent.com/Firstp1ck/captureage-bin/5e98bb989ddee3e6d44e55b2d1d9b178b7cc75d7"
SRC_URI="
	https://captureage.com/api/cade/download/prod/${_archive}
	${_source}/captureage -> captureage
	${_source}/configure_game.py -> configure_game.py
	${_source}/captureage.desktop -> captureage.desktop
	${_source}/captureage.png -> captureage.png
	${_source}/captureage.reg -> captureage.reg
	${_source}/LICENSE -> LICENSE
	${_source}/README.md -> README.md
"

LICENSE="all-rights-reserved"
SLOT="0"
KEYWORDS="~amd64"
# The proprietary payload is fetched from its live download endpoint and must
# not be redistributed from Gentoo mirrors or binary package hosts.
RESTRICT="bindist mirror"

BDEPEND="app-arch/libarchive"
RDEPEND="
	app-emulation/protontricks
	games-util/steam-launcher
	dev-lang/python
"

S="${WORKDIR}"

src_unpack() {
	mkdir "${WORKDIR}/captureage-app" || die
	bsdtar -xf "${DISTDIR}/${_archive}" -C "${WORKDIR}/captureage-app" || die

	local file
	for file in captureage configure_game.py captureage.desktop captureage.png captureage.reg LICENSE README.md; do
		cp "${DISTDIR}/${file}" "${WORKDIR}/${file}" || die
	done

	grep -Fq "\"version\": \"${PV}\"" \
		"${WORKDIR}/captureage-app/resources/app/package.json" ||
		die "Downloaded CaptureAge payload version does not match ${PV}"
}

src_install() {
	insinto /opt/captureage
	doins -r "${WORKDIR}/captureage-app/."

	dobin "${WORKDIR}/captureage"
	insinto /usr/share/captureage
	doins "${WORKDIR}/configure_game.py" "${WORKDIR}/captureage.reg"

	insinto /usr/share/applications
	doins "${WORKDIR}/captureage.desktop"
	insinto /usr/share/pixmaps
	doins "${WORKDIR}/captureage.png"

	dodoc "${WORKDIR}/README.md"
	insinto "/usr/share/licenses/${PF}"
	doins "${WORKDIR}/LICENSE"
}
