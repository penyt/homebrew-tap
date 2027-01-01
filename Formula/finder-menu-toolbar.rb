class FinderMenuToolbar < Formula
  desc "Adds New File, Open Folder With and more to Finder's menu and toolbar"
  homepage "https://github.com/penyt/finder-menu-toolbar"
  url "https://github.com/penyt/finder-menu-toolbar/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "8298e288520b0846326f798089d673da532156e69a6c818cca30250581d28005"
  license "MIT"

  depends_on macos: :ventura

  deny_network_access!

  def install
    system "scripts/build.sh", prefix
    bin.install "scripts/finder-menu-toolbar"
  end

  def caveats
    <<~EOS
      To add Finder Menu Toolbar to Finder, run:
        finder-menu-toolbar enable

      To update later, run this, then `finder-menu-toolbar enable` again:
        brew update && brew upgrade finder-menu-toolbar

      To choose which items appear and which apps open:
        finder-menu-toolbar settings

      Before `brew uninstall finder-menu-toolbar`, run:
        finder-menu-toolbar disable
    EOS
  end

  test do
    assert_path_exists prefix/"Finder Menu Toolbar.app/Contents/PlugIns/FinderMenuToolbarExtension.appex"
    system "codesign", "--verify", "--deep", prefix/"Finder Menu Toolbar.app"
  end
end
