cask "pkbrain" do
  version "2026.12.24"
  sha256 "e5173c34dc1e119e37215f5c9c430696132cfeb08c0bd66858ed800bfec7b66c"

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
