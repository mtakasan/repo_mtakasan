# ============================================================
# 添付ファイルのゾーン情報保存を無効化
# Windows 11
# ============================================================

$ErrorActionPreference = "Stop"

$REG_PATH = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Policies\Attachments"

# レジストリキー作成
New-Item -Path $REG_PATH -Force | Out-Null

# グループポリシー相当の設定
New-ItemProperty `
    -Path $REG_PATH `
    -Name "SaveZoneInformation" `
    -PropertyType DWord `
    -Value 1 `
    -Force | Out-Null

Write-Host ""
Write-Host "Zone.Identifierの保存を無効化しました。"
Write-Host "対象ユーザー：$env:USERNAME"
Write-Host ""

# ============================================================


# ============================================================
# 設定確認
# ============================================================
#Get-ItemProperty -Path $REG_PATH -Name SaveZoneInformation

# ============================================================
設定を元に戻すPS1
# ============================================================
#<WritingBlock id="73183" variant="standard">$REG_PATH = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Policies\Attachments"
#
#Remove-ItemProperty     -Path $REG_PATH
#-Name SaveZoneInformation `
#-ErrorAction SilentlyContinue
#
#Write-Host "Zone.Identifierの保存設定を標準状態に戻しました。"