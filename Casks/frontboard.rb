cask "frontboard" do
  version "0.1.0"
  sha256 "405162aacffd5ad2aa8f3341cf9d6cad47022804dd2a6f3d76b7d70029b84d88"

  url "https://github.com/ntedvs/frontboard/releases/download/v#{version}/Frontboard-#{version}.dmg"
  name "Frontboard"
  desc "Menu bar app for removing image backgrounds via clipboard"
  homepage "https://github.com/ntedvs/frontboard"

  depends_on macos: ">= :ventura"

  app "Frontboard.app"

  zap trash: [
    "~/Library/Preferences/com.nate.Frontboard.plist",
    "~/Library/Application Support/Frontboard",
  ]
end
