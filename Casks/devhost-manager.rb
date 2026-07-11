# Homebrew cask template for DevHost Manager.
#
# To publish: create a tap repo "badursun/homebrew-tap" and copy this file to
# Casks/devhost-manager.rb, then fill in `version` and `sha256` from the release
# (see the DevHost-Manager.zip.sha256 produced by `make notarize`).
#
# Users then install with:
#   brew install --cask badursun/tap/devhost-manager
cask "devhost-manager" do
  version "0.1.0"
  sha256 "65f710e9b331dcba118d777943fa513fe5bb89abfaeb514a64eb6029164138e9"

  url "https://github.com/badursun/DevHost-Manager/releases/download/v#{version}/DevHost-Manager.zip"
  name "DevHost Manager"
  desc "Local domains for running Docker projects"
  homepage "https://github.com/badursun/DevHost-Manager"

  depends_on macos: ">= :big_sur"

  app "DevHost Manager.app"

  uninstall quit: "com.badursun.devhost"

  zap trash: [
    "~/Library/Application Support/DevHost",
  ]
end
