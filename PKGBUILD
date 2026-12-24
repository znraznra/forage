# Maintainer: Lapin UX <https://github.com/znraznra/lapin-ux>
#
# Forage: the file explorer of Lapin UX, COSMIC Files with Lapin UX's command
# bar and layout. Outside a Lapin UX session it behaves like stock COSMIC
# Files. Installed by Lapin UX at install time (install.sh); it replaces the
# cosmic-files package, and lapin-explorer, its name before it became Forage.
pkgname=forage
pkgver=0.1.0
pkgrel=1
pkgdesc="Forage, the file explorer of Lapin UX: COSMIC Files with a familiar command bar and layout (stock COSMIC Files outside a Lapin session)"
arch=('x86_64' 'aarch64')
url="https://github.com/znraznra/forage"
license=('GPL-3.0-only')
makedepends=('cargo' 'git' 'just' 'clang' 'pkgconf' 'fontconfig' 'libxkbcommon' 'wayland' 'glib2')
depends=('cosmic-icon-theme' 'libgcc' 'glib2' 'glibc' 'gvfs' 'libxkbcommon' 'xdg-utils' 'zstd')
# Same versioned provides as the COSMIC package this replaces (epoch-1.11.0).
_cosmic_ver='1:1.11.0'
provides=("cosmic-files=$_cosmic_ver")
conflicts=('cosmic-files' 'lapin-ux-cosmic-files' 'lapin-explorer')
replaces=('lapin-explorer')
# The COSMIC Files commit the patches were made against.
_files_commit=$(cat "$startdir/cosmic-files.commit")
source=("cosmic-files::git+https://github.com/pop-os/cosmic-files.git#commit=${_files_commit}")
sha256sums=('SKIP')
# Built and packaged without LTO or stripping, like the rest of Lapin UX.
options=('!lto' '!strip')

pkgver() {
    printf '0.1.0.r%s.g%s' "$(git -C "$startdir" rev-list --count HEAD)" "$(git -C "$startdir" rev-parse --short HEAD)"
}

prepare() {
    cd "$srcdir/cosmic-files"
    "$startdir/apply-patches.sh" "$srcdir/cosmic-files"
    rm -f rust-toolchain rust-toolchain.toml
    cargo fetch --locked --target "$(rustc -vV | sed -n 's/host: //p')"
}

build() {
    cd "$srcdir/cosmic-files"
    # Shown on the About page in a Lapin UX session.
    export FORAGE_VERSION="$pkgver"
    just build-release --frozen
}

package() {
    cd "$srcdir/cosmic-files"
    just rootdir="$pkgdir" install
    install -Dm644 LICENSE "$pkgdir/usr/share/licenses/$pkgname/LICENSE"
}
