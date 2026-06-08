# Download Stitch screen PNGs for PropEdge Glassmorphic UI Redesign
# Project ID: 4820816000564866163
#
# Requires STITCH_API_KEY or gcloud OAuth (see https://github.com/google-labs-code/stitch-sdk)

$ErrorActionPreference = "Stop"
$ProjectRoot = Split-Path -Parent $PSScriptRoot
$AssetsDir = Join-Path $ProjectRoot "assets\stitch"
New-Item -ItemType Directory -Force -Path $AssetsDir | Out-Null

$screens = @{
  "seamless_analytics"           = "13489bdb000f4b389fce44b9a31328d7"
  "seamless_entry_detail"        = "4012f1dc32684da089b0e715ce1553a9"
  "updated_sign_in_hero"         = "4f997ba81ae04f4cb396bb8720976e9e"
  "risk_guardian_setup"          = "8da40282f83d4210bfc6aabffdd0f3a3"
  "risk_guardian_analysis"       = "9818ff167e394688afff91814c763380"
  "seamless_trade_journal"       = "b6abff5ab1494d7fb4babffa91eb5231"
  "seamless_settings"            = "de4f082ec80b4abdb4ca678af9508f60"
  "polished_home_dashboard"      = "5cb83d55765b45518402049b567aa9c9"
  "daily_drawdown_analysis"      = "7065361b6e8f4f0cb3c505443c974643"
  "connect_mt5_account"          = "c3618dec37ee4effbe56152475977df8"
  "weekly_performance"           = "75eafe2a02694cdb8405610d2b2b96e7"
}

$projectId = "4820816000564866163"

if (-not $env:STITCH_API_KEY) {
  Write-Host "STITCH_API_KEY not set. Install @google/stitch-sdk and run:"
  Write-Host "  npx -y @google/stitch-sdk"
  Write-Host "Then use getScreen().getImage() for signed URLs and curl -L to download."
  Write-Host ""
  Write-Host "Example Node one-liner (after npm i @google/stitch-sdk):"
  Write-Host @"
  const { Stitch } = require('@google/stitch-sdk');
  const s = new Stitch({ apiKey: process.env.STITCH_API_KEY });
  const p = s.project('$projectId');
  const screen = await p.getScreen('SCREEN_ID');
  console.log(await screen.getImage());
"@
  exit 1
}

# Attempt via npx stitch-sdk CLI pattern if node is available
if (Get-Command node -ErrorAction SilentlyContinue) {
  foreach ($entry in $screens.GetEnumerator()) {
    $name = $entry.Key
    $screenId = $entry.Value
    $outFile = Join-Path $AssetsDir "$name.png"
    Write-Host "Fetching $name ..."
    $script = @"
const { Stitch } = require('@google/stitch-sdk');
(async () => {
  const stitch = new Stitch({ apiKey: process.env.STITCH_API_KEY });
  const project = stitch.project('$projectId');
  const screen = await project.getScreen('$screenId');
  const url = await screen.getImage();
  console.log(url);
})();
"@
    $url = $script | node -e "process.stdin.on('data',d=>eval(d.toString()))" 2>$null
    if ($url) {
      curl.exe -L $url.Trim() -o $outFile
      Write-Host "  -> $outFile"
    }
  }
} else {
  Write-Host "Node.js required for automated download."
  exit 1
}

Write-Host "Done. Assets in $AssetsDir"
