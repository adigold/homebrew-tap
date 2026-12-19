# Homebrew cask for MonoGramX, the Mac app for the Monogram Creative Console.
#   brew install adigold/tap/monogramx
# The app needs a free serial the first time it opens: https://monogramx.app/?get
# It updates itself after that, so version and sha256 here only matter for new installs.
cask "monogramx" do
  version "0.5.3"
  sha256 "8510baed3587d6d8379dcace0f3671dac3b0a7f1031770154374d353584f52a8"

  url "https://github.com/adigold/MonoGramX-updates/releases/download/v#{version}/MonoGramX-#{version}.zip"
  name "MonoGramX"
  desc "Mac app for the Monogram Creative Console"
  homepage "https://monogramx.app"

  auto_updates true
  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "MonoGramX.app"

  caveats <<~EOS
    MonoGramX needs a free serial number the first time you open it.
    Get yours by email here: https://monogramx.app/?get
  EOS

  zap trash: [
    "~/Library/Application Support/MonoGramX",
    "~/Library/Preferences/com.adigoldstein.MonoGramX.plist",
  ]
end
