cask "pkbrain" do
  version "2026.12.35"
  sha256 "421a40924f871e09bec9ed04aa27ae9d0981c0bb52a6d066ce74f1f8a37fee18"

  url "https://github.com/mondary/PKbrain/releases/download/v#{version}/PKbrain-#{version}.dmg"
  name "PKbrain"
  desc "Native macOS notes app with edge sticky notes, inline calculations and clipboard drawer"
  homepage "https://github.com/mondary/PKbrain"

  livecheck do
    url :homepage
    strategy :github_latest do |json|
      json["tag_name"].sub(/\Av/, "")
    end
  end

  app "PKbrain.app"
end
