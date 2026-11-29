# Homebrew cask for MonoGramX, the Mac app for the Monogram Creative Console.
#   brew install adigold/tap/monogramx
# The app needs a free serial the first time it opens: https://monogramx.adigoldstein.com/?get
# It updates itself after that, so version and sha256 here only matter for new installs.
cask "monogramx" do
  version "0.5.0"
  sha256 "0c4de9908fc242551de4904585df6e83cef281008d2348759096339d1efe75c1"

  url "https://github.com/adigold/MonoGramX-updates/releases/download/v#{version}/MonoGramX-#{version}.zip",
      verified: "github.com/adigold/MonoGramX-updates/"
  name "MonoGramX"
  desc "Mac app for the Monogram Creative Console"
  homepage "https://monogramx.adigoldstein.com"

  auto_updates true
  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "MonoGramX.app"

  caveats <<~EOS
    MonoGramX needs a free serial number the first time you open it.
    Get yours by email here: https://monogramx.adigoldstein.com/?get
  EOS

  zap trash: [
    "~/Library/Application Support/MonoGramX",
    "~/Library/Preferences/com.adigoldstein.MonoGramX.plist",
  ]
end
