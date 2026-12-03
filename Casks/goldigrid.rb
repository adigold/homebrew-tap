cask "goldigrid" do
  version "0.2.35"
  sha256 "d01c2562807bd7efafad20b8519f062452e6f7407c5940bfd82dcc6dfa6c468b"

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
