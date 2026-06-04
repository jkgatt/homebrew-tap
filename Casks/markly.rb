cask "markly" do
  version "0.1.0"
  sha256 "c11fded751f8b03e04676aa2201618a98a5fa1e6899bf15fa3682251976a1ae5"

  url "https://github.com/jkgatt/Markly/releases/download/v#{version}/Markly.zip"
  name "Markly"
  desc "Fast, native macOS Markdown viewer and editor"
  homepage "https://github.com/jkgatt/Markly"

  app "Markly.app"

  caveats <<~EOS
    Markly is ad-hoc signed (not notarized). On first launch macOS may block it.
    Right-click Markly.app and choose Open, or run:
      xattr -dr com.apple.quarantine "#{appdir}/Markly.app"
  EOS
end
