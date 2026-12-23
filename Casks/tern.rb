cask "tern" do
  arch arm: "arm64", intel: "x86_64"

  # "<release>,<build id>": Stencil's download path carries a build id that
  # isn't derivable from the release number.
  version "1.0.3,20261223-151650-8055aad"
  sha256 arm:   "9fe30eae48c1f01ef3fb70dc329df1020190e96a793d051812b17a488b8e0200",
         intel: "f1914fa66236a986869c87a8281600a6f45a77c3d2cc75f892b8aa9a81755b98"

  url "https://dl.stencil.so/builds/tern/#{version.csv.second}/Tern-#{version.csv.first}-macos-#{arch}.dmg"
  name "Tern"
  desc "Rust-native terminal workspace"
  homepage "https://stencil.so/tern"

  # Tern updates itself in place (signed manifest); this pin is only the
  # first-install build, so brew leaves it alone afterwards.
  auto_updates true
  depends_on macos: :ventura

  # Tern links the `tern` CLI itself on first launch.
  app "Tern.app"

  zap trash: [
    "~/Library/Application Support/so.stencil.tern",
    "~/Library/Caches/so.stencil.tern",
    "~/Library/Preferences/so.stencil.tern.plist",
    "~/Library/Saved Application State/so.stencil.tern.savedState",
  ]
end
