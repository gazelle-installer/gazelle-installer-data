pkgname=gazelle-installer-data
pkgver=24.10.1
pkgrel=1
pkgdesc="Branding and installer.conf data for gazelle-installer"
arch=('any')
url="https://github.com/gazelle-installer/gazelle-installer-data"
license=('GPL3')
source=(
  "installer.conf"
  "services.list"
  "live-to-installed"
  "rc.local.install"
  "logo.png"
  "backdrop-textbox.png"
  "LICENSE"
)
sha256sums=(
  'a7d880da04ec565af482a2231368c6f27e69ae3ca64c5e6fb607b35d152b0a11'
  'f6adb28c43465b5df289fda96b9c1eff34f3f5f07d020b67eaf9d5382d0295a5'
  '4b3532d07f181ab46c59b7e611ed1bc02356358cb2a691396693621ea783f1c6'
  'b2455d7720c3bedd14b27c5e3e4ed1c64afa66903a811c5d68360cc3eb85f52e'
  '2fdded98d27fa0561012ebd3f7ffda6b00c08d88a2acbb9877a0495081e7c1b6'
  'dc1b4348d83f9cc6b0013a1f09b36fd3f0238cb1bf3480e0f4259e93ad1080fe'
  '8ceb4b9ee5adedde47b31e975c1d90c73ad27b6b165a1dcd80c7c545eb65b903'
)

package() {
  install -Dm644 installer.conf "$pkgdir/usr/share/gazelle-installer-data/installer.conf"
  install -Dm644 services.list "$pkgdir/usr/share/gazelle-installer-data/services.list"
  install -Dm644 logo.png "$pkgdir/usr/share/gazelle-installer-data/logo.png"
  install -Dm644 backdrop-textbox.png "$pkgdir/usr/share/gazelle-installer-data/backdrop-textbox.png"
  install -Dm755 live-to-installed "$pkgdir/usr/bin/live-to-installed"
  install -Dm644 rc.local.install "$pkgdir/usr/share/antiX/rc.local.install"
  install -Dm644 LICENSE "$pkgdir/usr/share/licenses/$pkgname/LICENSE"
}
