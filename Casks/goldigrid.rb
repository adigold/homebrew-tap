cask "goldigrid" do
  version "0.2.34"
  sha256 "dd183a0fb7d7d0d7fd2c7005132e193b0b79ec55380797e7bde6bfa4bd1ce3a9"

  url "https://goldigrid.com/download/GoldiGrid-#{version}.dmg"
  name "GoldiGrid"
  desc "Run many coding agents side by side in one window"
  homepage "https://goldigrid.com/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :monterey"

  app "GoldiGrid.app"

  zap trash: "~/Library/Application Support/GoldiGrid"
end
