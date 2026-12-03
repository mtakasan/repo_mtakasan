# ============================================================
# 社内Webシステムをイントラネットゾーンに登録
# Windows 11 / 全ユーザー対象
# ============================================================

$ErrorActionPreference = "Stop"

$BASE_PATH = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\Internet Settings"
$ZONE_PATH = Join-Path $BASE_PATH "ZoneMapKey"

# 管理者権限確認
$IS_ADMIN = ([Security.Principal.WindowsPrincipal] `
    [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole(
    [Security.Principal.WindowsBuiltInRole]::Administrator
)

if (!$IS_ADMIN) {
    throw "管理者権限で実行してください。"
}

# ポリシー設定を有効化
New-Item -Path $BASE_PATH -Force | Out-Null

New-ItemProperty `
    -Path $BASE_PATH `
    -Name "ListBox_Support_ZoneMapKey" `
    -PropertyType DWord `
    -Value 1 `
    -Force | Out-Null

# ゾーン割り当て
New-Item -Path $ZONE_PATH -Force | Out-Null

New-ItemProperty `
    -Path $ZONE_PATH `
    -Name "https://intra.example.local" `
    -PropertyType String `
    -Value "1" `
    -Force | Out-Null

Write-Host "社内Webシステムのイントラネット登録が完了しました。"