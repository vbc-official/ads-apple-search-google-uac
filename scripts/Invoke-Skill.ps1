<#
.SYNOPSIS
PowerShell runner for standalone skill repository ads-apple-search-google-uac.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/ads-apple-search-google-uac'
)

$ErrorActionPreference = 'Stop'
$SkillId = '139'
$SkillSlug = 'ads-apple-search-google-uac'
$RepoUrl = 'https://github.com/vbc-official/ads-apple-search-google-uac.git'

$RequiredInputs = @(
    @{ Field = 'Thông tin App & Nền tảng'; Detail = 'App Store ID (iOS), Google Play Package Name (Android) và danh mục ứng dụng.' },
    @{ Field = 'Hệ thống đo lường (MMP / SDK)'; Detail = 'Firebase, AppsFlyer hoặc Adjust; danh sách sự kiện chuẩn (install, sign_up, tutorial_complete, purchase).' },
    @{ Field = 'Ngân sách & Mục tiêu CPI/CPA'; Detail = 'Ngân sách tháng cho iOS và Android; mức CPI tối đa và Cost per First Purchase / Day-7 ROAS mục tiêu.' },
    @{ Field = 'Tài sản Store & Creative'; Detail = 'App Store Screenshots, Custom Product Pages (CPP), video dọc/ngang và ảnh HTML5 cho Google UAC.' }
)
$Checklist = @(
    'Sơ đồ cấu trúc 4 chiến dịch Apple Search Ads (Brand, Category, Competitor, Discovery + Negative List).',
    'Kế hoạch triển khai Google App Campaigns (tCPI -> tCPA/tROAS) kèm bộ Asset Pack đa định dạng.',
    'Bảng ánh xạ sự kiện MMP/Firebase và SKAdNetwork Conversion Value.',
    'Báo cáo theo dõi phễu App: Impressions -> TTR -> CR -> CPI -> Cost/Registration -> Cost/Purchase -> D7 Retention.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Tối ưu Apple Search Ads và Google App Campaigns tăng cài đặt'
            Category = 'Quảng cáo Trả phí Đa kênh (Paid Ads & Growth)'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
