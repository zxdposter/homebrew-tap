cask "clipshelf" do
  arch arm: "arm64", intel: "x86_64"

  version "0.16.0"
  sha256 arm:   "0de9932dcfb8a0027dcfd7431a5dc9b3ca45cdfd47d4ce12a73f6f9b82c5817e",
         intel: "79c224001183eea8230fa5e598f7c2192cc2be6be364d8b594156b5b6dc3a6a1"

  url "https://github.com/zxdposter/ClipShelf/releases/download/v#{version}/ClipShelf-#{version}-macOS-#{arch}.dmg"
  name "ClipShelf"
  desc "Clipboard manager with searchable history and collections"
  homepage "https://github.com/zxdposter/ClipShelf"

  depends_on macos: :sonoma

  app "ClipShelf.app"
  binary "#{appdir}/ClipShelf.app/Contents/MacOS/fcp", target: "fcp"
  binary "#{appdir}/ClipShelf.app/Contents/MacOS/cpx", target: "cpx"
end
