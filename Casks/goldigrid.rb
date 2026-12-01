cask "goldigrid" do
  version "0.2.31"
  sha256 "ea8ded7d333f027ec49f7f9e51c1fe5e65791c44db43e942c7af139d21d9bcc1"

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
