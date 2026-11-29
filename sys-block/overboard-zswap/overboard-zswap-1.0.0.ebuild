# Copyright 1999-2026 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="automatic configuration for zswap"
GITHUB_REPO="https://github.com/piedar/overboard"
HOMEPAGE="${GITHUB_REPO}"
LICENSE="GPL-3"

SLOT="0"
KEYWORDS="amd64"
IUSE=""

RDEPEND="
  sys-apps/systemd
"

S="${WORKDIR}"

_DEST='/lib/tmpfiles.d/'
_CONF='00-overboard-zswap.conf'

src_install() {
  insinto "${_DEST}"
  doins "${FILESDIR}/${_CONF}"
}

pkg_postinst() {
  systemd-tmpfiles --create "${_DEST}/${_CONF}"
}
