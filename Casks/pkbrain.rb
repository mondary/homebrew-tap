cask "pkbrain" do
  version "2026.12.32"
  sha256 "b0d0ddf4634f8118bcb27162ead24ab9ab14dc0d4e99898fc81fb8fc70aee2ff"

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
