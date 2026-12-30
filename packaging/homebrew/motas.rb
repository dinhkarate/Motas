cask "motas" do
  version "0.2.0"
  sha256 "6e2a77afb06b0ba311187a1e498547e220dae140d2a3e9ea8c7df8ec3b8576d7"

  url "https://github.com/dinhkarate/Motas/releases/download/v#{version}/Motas-#{version}.zip"
  name "Motas"
  desc "Menu bar AI quota monitor for CLIProxyAPI, 9Router and Orca accounts"
  homepage "https://github.com/dinhkarate/Motas"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Motas.app"
  binary "#{appdir}/Motas.app/Contents/MacOS/Motas", target: "motas"

  zap trash: [
    "~/Library/Application Support/Motas",
    "~/Library/Group Containers/group.dev.motas",
    "~/Library/Preferences/dev.motas.app.plist",
  ]

  caveats <<~EOS
    Motas is ad-hoc signed, not notarized. If macOS blocks the first launch,
    open System Settings → Privacy & Security and click Open Anyway.
    After each update macOS asks once to let Motas read its proxy
    credentials from Keychain: open the menu bar panel, click Allow…,
    then choose Always Allow.
  EOS
end
