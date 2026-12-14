cask "clipshelf" do
  arch arm: "arm64", intel: "x86_64"

  version "0.17.0"
  sha256 arm:   "bcb27dc8648d10359cc18da18e065738ac9fca58573ef9e273b94619db4e76b9",
         intel: "186c4359f5a3bda51ccdc93c560025d0c66609b246a2274d0c02e7915cccf622"

  url "https://github.com/zxdposter/ClipShelf/releases/download/v#{version}/ClipShelf-#{version}-macOS-#{arch}.dmg"
  name "ClipShelf"
  desc "Clipboard manager with searchable history and collections"
  homepage "https://github.com/zxdposter/ClipShelf"

  depends_on macos: :sonoma

  app "ClipShelf.app"
  binary "#{appdir}/ClipShelf.app/Contents/MacOS/fcp", target: "fcp"
  binary "#{appdir}/ClipShelf.app/Contents/MacOS/cpx", target: "cpx"
end
