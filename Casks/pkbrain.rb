cask "pkbrain" do
  version "2026.12.33"
  sha256 "ec7ec54047644b509eeb7e75fda05d63f4378504d467be888d958d9e93c8d902"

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
