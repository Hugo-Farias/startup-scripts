$script_name = "rclone-backup"
$Host.UI.RawUI.WindowTitle = "rclone-scheduled-backup"

$date = Get-Date -Format 'yyyy.MM.dd-HH.mm.ss'
$log_path = "$PSScriptRoot/.log"
$log_name = "$($script_name)_$($date).log"
$log_temp = "$($log_name).temp"
New-Item -ItemType Directory -Path $log_path -Force | Out-Null

Start-Transcript -Path "$log_path/$log_temp"

$documents = "D:/Users/Hugo/Documents"
$options = @(
    "-v"
    "-P"
    "--exclude", ".gitignore"
    "--exclude", ".git/**"
    "--exclude", "**/.gitignore"
    "--exclude", "**/.git*/**"
    "--exclude", "**/*.log"
    "--exclude", ".log/**"
    "--exclude", "**/.log/**"
    "--exclude", "**/logs/**"
    "--exclude", "logs/**"
    # "--copy-links"
    # "--dry-run"
)

function upload {
    param (
        [string]$Name,
        [string]$Source,
        [string]$Destination,
        [string[]]$AdditionalOptions = @()
    )

    Write-Host "`r`n===$Name===" -ForegroundColor Green
    Write-Host $date
    Write-Host $Source "gdrive:rclone/$Destination" $AdditionalOptions
    rclone copy $Source "gdrive:rclone/$Destination" $options $AdditionalOptions
}

upload ".config" "$HOME/.config" ".config" @("--max-size", "10M", "--exclude", ".wrangler/")
upload "Neovim Undo Files" "$HOME/AppData/Local/nvim-data/undo" "nvim-data/undo"
upload "Neovim Shada Files" "$HOME/AppData/Local/nvim-data/shada" "nvim-data/shada"
upload "Neovim Grapple Files" "$HOME/AppData/Local/nvim-data/grapple/" "nvim-data/grapple"
upload "startup-scripts" "$documents/startup-scripts" "startup-scripts"
upload "EqualizerAPO config" "C:/Program Files/EqualizerAPO/config/config.txt" "equalizerapo/config"
upload "Curriculo" "$documents/Curriculo/" "curriculo"
upload "Scripts" "$documents/Scripts/" "scripts"
upload "AutoHotKey" "$documents/AutoHotKey/" "autohotkey"
upload "steam-rom-manager" "$HOME/AppData/Roaming/steam-rom-manager/userData/" "steam-rom-manager/userdata"
upload "Kanata" "C:/Aplications/Kanata/holdMotion.kbd" "kanata"
upload "PowerShell config" "$documents/System_Documents/PowerShell" "powershell/"
upload "Mailspring config" "$HOME/AppData/Roaming/Mailspring/config.json" "mailspring"
upload "Mailspring keymap" "$HOME/AppData/Roaming/Mailspring/keymap.json" "mailspring"
upload "Browser history" "$HOME/AppData/Local/BraveSoftware/Brave-Browser/User Data/Default/History" "browser/chromium/history"
upload "Browser history-journal" "$HOME/AppData/Local/BraveSoftware/Brave-Browser/User Data/Default/History-journal" "browser/chromium/history"
upload "Browser Bookmarks" "$HOME/AppData/Local/BraveSoftware/Brave-Browser/User Data/Default/Bookmarks" "browser/chromium/bookmarks"
upload "Browser Bookmark Merged" "$HOME/AppData/Local/BraveSoftware/Brave-Browser/User Data/Default/BookmarkMergedSurfaceOrdering" "browser/chromium/bookmarks"

upload "Saves:KoeiTecmo" "$documents/System_Documents/KoeiTecmo/" "saves/koeitecmo"
upload "Saves:3DS" "D:/Games/!Emulation/3DS/#/.config/sdmc" "saves/3ds/sdmc"
upload "Saves:Xenia" "$documents/System_Documents/Xenia" "saves/xenia/"
upload "Saves:Tekken 7" "$HOME/AppData/Local/TekkenGame/Saved/SaveGames/TEKKEN7" "saves/tekken7"
upload "Saves:Clair Obscur: Expedition 33" "$HOME/AppData/Local/Sandfall/Saved" "saves/clairobscur-expedition33"

upload "Onedrive" "D:/OneDrive/" "onedrive"

Stop-Transcript
Rename-Item "$log_path/$log_temp" "$log_path/$log_name"
# rclone tree "$drive" -all
