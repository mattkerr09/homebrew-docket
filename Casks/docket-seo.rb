cask "docket-seo" do
  arch arm: "arm64", intel: "x86_64"

  version "1.3.171"
  sha256 arm:   "9cd3abff64abd079bd6b9b2a8df9e5208cdd73ee372e0b2565afb51b83f77df7",
         intel: "00a32c25cf3920efd3ac2752c9c7aa36241660ebdfacc4c23640fe74b959432b"

  url "https://github.com/mattkerr09/docket-site/releases/download/v#{version}/Check-Engine-SEO-#{version}-#{arch}.dmg",
      verified: "github.com/mattkerr09/docket-site/"
  name "Check Engine SEO"
  desc "Website SEO audit app that runs on your own computer"
  homepage "https://checkengineseo.com/"

  livecheck do
    url "https://docketseo.app/updater.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :monterey

  app "Check Engine SEO.app"

  uninstall launchctl: "app.docket.watchdog"

  zap trash: [
    "~/.docket",
    "~/Library/Application Support/Docket",
    "~/Library/Caches/app.docket.desktop",
    "~/Library/Caches/app.docketseo.updates",
    "~/Library/LaunchAgents/app.docket.watchdog.plist",
    "~/Library/Preferences/app.docket.desktop.plist",
    "~/Library/WebKit/app.docket.desktop",
  ]
end
