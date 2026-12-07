cask "pkbrain" do
  version "2026.12.30"
  sha256 "955331be41f6600104a9f026cb08b1e21acdcc8ac9fdad03d02c752d44498d02"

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
