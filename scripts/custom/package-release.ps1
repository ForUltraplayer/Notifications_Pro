# @file package-release.ps1
# @brief Notifications Pro KR-Mnyang GitHub 릴리스 자산 3개를 만든다.
#        1) 지정 커밋을 git archive로 묶어 <배포명>-source.zip을 만들고(GPL 대응 소스)
#        2) 그 zip을 임시 폴더에 풀어 테스트(-SkipTests로 생략)와 publish.ps1을 실행한 뒤
#        3) publish 산출물·설치/제거 스크립트·설치 안내·BUILD-INFO.json·FILE-SHA256SUMS.txt를 <배포명>-win-x64.zip으로 묶고
#        4) 두 zip의 SHA256SUMS.txt를 쓴다. 실행 파일과 source.zip은 같은 커밋에서 나오며, 커밋하지 않은 변경은 들어가지 않는다.
#        GitHub 릴리스를 만들거나 올리지 않는다. 앱을 실행하지 않는다.
[CmdletBinding()]
param(
    # 배포 식별자(= 릴리스 태그). 예: v1.1.10.37-kr-mnyang.2. 앱 버전은 csproj의 <Version>과 같아야 한다.
    [Parameter(Mandatory = $true)][string]$Distribution,
    # 패키징할 커밋(브랜치·태그·해시). 기본값은 HEAD
    [string]$Ref = 'HEAD',
    # 출력 폴더. 기본값은 <저장소>\dist\release\<배포 식별자>
    [string]$OutputDir,
    [switch]$SkipTests
)

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression, System.IO.Compression.FileSystem
$repoRoot = (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path
$appName = 'NotificationsProKR-Mnyang'

if (-not (Get-Command git -ErrorAction SilentlyContinue)) { throw 'git을 찾지 못했습니다.' }
if (-not (Get-Command dotnet -ErrorAction SilentlyContinue)) { throw 'dotnet SDK를 찾지 못했습니다.' }

# 1. 커밋·버전·태그 확인
$commit = (& git -C $repoRoot rev-parse --verify --quiet "$Ref^{commit}")
if ($LASTEXITCODE -ne 0 -or -not $commit) { throw "커밋을 찾지 못했습니다: $Ref" }
$commit = $commit.Trim()
$csproj = (& git -C $repoRoot show "${commit}:src/NotificationsPro/NotificationsPro.csproj") -join "`n"
if ($csproj -notmatch '<Version>([^<]+)</Version>') { throw 'NotificationsPro.csproj에서 <Version>을 찾지 못했습니다.' }
$version = $Matches[1].Trim()
if ($Distribution -notmatch "^v$([regex]::Escape($version))-kr-mnyang\.\d+$") {
    throw "배포 식별자 형식이 맞지 않습니다: $Distribution (기대: v$version-kr-mnyang.<번호>)"
}
$tagCommit = (& git -C $repoRoot rev-parse --verify --quiet "refs/tags/$Distribution^{commit}")
if ($LASTEXITCODE -eq 0 -and $tagCommit) {
    if ($tagCommit.Trim() -ne $commit) { throw "태그 $Distribution 는 다른 커밋($($tagCommit.Trim()))을 가리킵니다. 패키징 커밋: $commit" }
} else {
    Write-Warning "태그 $Distribution 가 아직 없습니다. 릴리스 전에 $commit 에 태그를 붙이세요."
}
if ((& git -C $repoRoot rev-parse HEAD).Trim() -eq $commit -and (& git -C $repoRoot status --porcelain)) {
    Write-Warning '작업 트리에 커밋하지 않은 변경이 있습니다. 패키지에는 커밋된 내용만 들어갑니다.'
}

# 2. 출력 폴더: 이미 있으면 저장소 dist\ 아래일 때만 지운다.
if (-not $OutputDir) { $OutputDir = Join-Path $repoRoot "dist\release\$Distribution" }
$OutputDir = [IO.Path]::GetFullPath($OutputDir)
$distRoot = [IO.Path]::GetFullPath((Join-Path $repoRoot 'dist')) + [IO.Path]::DirectorySeparatorChar
if (Test-Path -LiteralPath $OutputDir) {
    if (-not $OutputDir.StartsWith($distRoot, [StringComparison]::OrdinalIgnoreCase)) {
        throw "출력 폴더가 이미 있고 저장소 dist\ 밖이라 지우지 않습니다: $OutputDir"
    }
    Remove-Item -LiteralPath $OutputDir -Recurse -Force
}
New-Item -ItemType Directory -Path $OutputDir | Out-Null

$baseName = "$appName-$($Distribution.Substring(1))"
$sourceZip = Join-Path $OutputDir "$baseName-source.zip"
$winZip = Join-Path $OutputDir "$baseName-win-x64.zip"
$work = Join-Path ([IO.Path]::GetTempPath()) ("npro-release-" + [guid]::NewGuid().ToString('N').Substring(0, 8))
New-Item -ItemType Directory -Path $work | Out-Null

try {
    # 3. 대응 소스. 줄 끝을 LF로 고정해 실행 PC의 core.autocrlf와 무관하게 같은 내용이 나오게 한다.
    Write-Output "source: $commit -> $sourceZip"
    & git -C $repoRoot -c core.autocrlf=false -c core.eol=lf archive --format=zip --prefix="$appName-source/" -o $sourceZip $commit
    if ($LASTEXITCODE -ne 0) { throw "git archive 실패(종료 코드 $LASTEXITCODE)" }
    [IO.Compression.ZipFile]::ExtractToDirectory($sourceZip, $work)
    $src = Join-Path $work "$appName-source"

    # 4. 테스트(같은 소스)
    $tests = $null
    if (-not $SkipTests) {
        $resultsDir = Join-Path $work 'test-results'
        & dotnet test (Join-Path $src 'tests\NotificationsPro.Tests\NotificationsPro.Tests.csproj') -c Release --nologo `
            --logger 'trx;LogFileName=tests.trx' --results-directory $resultsDir
        if ($LASTEXITCODE -ne 0) { throw "테스트 실패(종료 코드 $LASTEXITCODE). 패키지를 만들지 않습니다." }
        $counters = ([xml](Get-Content -LiteralPath (Join-Path $resultsDir 'tests.trx') -Raw)).TestRun.ResultSummary.Counters
        $tests = [ordered]@{ passed = [int]$counters.passed; failed = [int]$counters.failed; skipped = [int]$counters.notExecuted }
    }

    # 5. publish(같은 소스의 publish.ps1). 산출물 검사는 publish.ps1이 한다.
    & (Join-Path $src 'scripts\custom\publish.ps1') | Out-Host
    $publishDir = Join-Path $src "dist\$appName"

    # 6. 필요 런타임 주 버전: runtimeconfig에서 읽고 install.ps1의 검사값과 맞는지 확인한다.
    $rc = (Get-Content -LiteralPath (Join-Path $publishDir "$appName.runtimeconfig.json") -Raw | ConvertFrom-Json).runtimeOptions
    $desktop = @(@($rc.frameworks) + @($rc.framework) | Where-Object { $_ -and $_.name -eq 'Microsoft.WindowsDesktop.App' })
    if ($desktop.Count -eq 0) { throw 'runtimeconfig.json에 Microsoft.WindowsDesktop.App 프레임워크가 없습니다.' }
    $runtimeMajor = ([version]$desktop[0].version).Major
    $installScript = Get-Content -LiteralPath (Join-Path $src 'scripts\custom\install.ps1') -Raw
    if ($installScript -notmatch '\$runtimeMajor\s*=\s*(\d+)' -or [int]$Matches[1] -ne $runtimeMajor) {
        throw "install.ps1의 런타임 검사값이 빌드 런타임 주 버전($runtimeMajor)과 다릅니다. install.ps1의 `$runtimeMajor를 고치세요."
    }

    # 7. ZIP 내용 구성
    $stageRoot = Join-Path $work 'stage'
    $stage = Join-Path $stageRoot $appName
    foreach ($d in @('dist', 'scripts\custom', 'docs\custom')) { New-Item -ItemType Directory -Path (Join-Path $stage $d) -Force | Out-Null }
    Copy-Item -LiteralPath $publishDir -Destination (Join-Path $stage "dist\$appName") -Recurse
    # 디버그 기호(.pdb)는 넣지 않는다(빌드 PC의 경로가 들어 있고, 기존 릴리스 ZIP에도 없음).
    Get-ChildItem -LiteralPath (Join-Path $stage 'dist') -Recurse -File -Filter '*.pdb' | Remove-Item -Force
    foreach ($rel in @('scripts\custom\install.ps1', 'scripts\custom\uninstall.ps1', 'docs\custom\MIGRATION-ko.md')) {
        Copy-Item -LiteralPath (Join-Path $src $rel) -Destination (Join-Path $stage $rel)
    }
    $utf8 = New-Object System.Text.UTF8Encoding($false)
    # cmd.exe 배치 파일은 CRLF로 둔다(source.zip은 LF).
    $cmdText = (Get-Content -LiteralPath (Join-Path $src 'scripts\custom\release\INSTALL.cmd') -Raw) -replace "`r?`n", "`r`n"
    [IO.File]::WriteAllText((Join-Path $stage 'INSTALL.cmd'), $cmdText, $utf8)
    $readme = Get-Content -LiteralPath (Join-Path $src 'scripts\custom\release\README-INSTALL-ko.md') -Raw -Encoding UTF8
    $fields = [ordered]@{
        '{{DISTRIBUTION}}' = $Distribution; '{{VERSION}}' = $version; '{{COMMIT}}' = $commit
        '{{RUNTIME_MAJOR}}' = [string]$runtimeMajor; '{{SOURCE_ZIP}}' = Split-Path -Leaf $sourceZip
    }
    foreach ($key in $fields.Keys) { $readme = $readme.Replace($key, $fields[$key]) }
    if ($readme -match '\{\{[A-Z_]+\}\}') { throw "README-INSTALL-ko.md에 채우지 않은 자리가 남았습니다: $($Matches[0])" }
    [IO.File]::WriteAllText((Join-Path $stage 'README-INSTALL-ko.md'), $readme, $utf8)

    $buildInfo = [ordered]@{
        distribution        = $Distribution
        applicationVersion  = $version
        commit              = $commit
        ref                 = $Ref
        preparedDate        = [DateTime]::UtcNow.ToString('yyyy-MM-dd')
        configuration       = 'Release'
        runtimeIdentifier   = 'win-x64'
        selfContained       = $false
        runtimePrerequisite = ".NET $runtimeMajor Desktop Runtime x64"
        sdk                 = (& dotnet --version).Trim()
        tests               = $tests
        sourceArchive       = Split-Path -Leaf $sourceZip
    }
    [IO.File]::WriteAllText((Join-Path $stage 'BUILD-INFO.json'), ($buildInfo | ConvertTo-Json -Depth 3), $utf8)

    $sumLines = @(Get-ChildItem -LiteralPath $stage -Recurse -File |
        ForEach-Object { [pscustomobject]@{ Rel = $_.FullName.Substring($stage.Length + 1).Replace('\', '/'); Path = $_.FullName } } |
        Sort-Object Rel |
        ForEach-Object { '{0}  {1}' -f (Get-FileHash -LiteralPath $_.Path -Algorithm SHA256).Hash.ToLowerInvariant(), $_.Rel })
    [IO.File]::WriteAllText((Join-Path $stage 'FILE-SHA256SUMS.txt'), (($sumLines -join "`n") + "`n"), $utf8)

    # 8. 실행 파일 ZIP과 체크섬
    [IO.Compression.ZipFile]::CreateFromDirectory($stageRoot, $winZip, [IO.Compression.CompressionLevel]::Optimal, $false)
    $zip = [IO.Compression.ZipFile]::OpenRead($winZip)
    $entries = @($zip.Entries | ForEach-Object { $_.FullName })
    $zip.Dispose()
    if (@($entries | Where-Object { $_.Contains('\') }).Count -gt 0) { throw 'ZIP 항목 경로에 역슬래시가 있습니다. PowerShell 7(pwsh)로 다시 실행하세요.' }
    $requiredEntries = @('INSTALL.cmd', 'README-INSTALL-ko.md', 'BUILD-INFO.json', 'FILE-SHA256SUMS.txt',
        'scripts/custom/install.ps1', 'scripts/custom/uninstall.ps1', "dist/$appName/$appName.exe") | ForEach-Object { "$appName/$_" }
    $missing = @($requiredEntries | Where-Object { $entries -notcontains $_ })
    if ($missing.Count -gt 0) { throw "ZIP에 필수 항목이 없습니다: $($missing -join ', ')" }

    $sums = @($winZip, $sourceZip | ForEach-Object {
        '{0}  {1}' -f (Get-FileHash -LiteralPath $_ -Algorithm SHA256).Hash.ToLowerInvariant(), (Split-Path -Leaf $_) })
    [IO.File]::WriteAllText((Join-Path $OutputDir 'SHA256SUMS.txt'), (($sums -join "`n") + "`n"), $utf8)
} finally {
    Remove-Item -LiteralPath $work -Recurse -Force -ErrorAction SilentlyContinue
}

Write-Output ''
Write-Output '== 릴리스 자산 =='
Get-ChildItem -LiteralPath $OutputDir -File | ForEach-Object { Write-Output ('{0,12:N0}  {1}' -f $_.Length, $_.Name) }
Write-Output ''
Get-Content -LiteralPath (Join-Path $OutputDir 'SHA256SUMS.txt')
Write-Output ''
Write-Output "커밋 $commit, 앱 버전 $version, .NET $runtimeMajor Desktop Runtime, 테스트: $(if ($tests) { "통과 $($tests.passed) / 실패 $($tests.failed) / 생략 $($tests.skipped)" } else { '실행하지 않음(-SkipTests)' })"
Write-Output 'GitHub 릴리스는 만들지 않았습니다. 올리는 예(태그가 이 커밋을 가리키는지 먼저 확인):'
Write-Output "  gh release create $Distribution `"$winZip`" `"$sourceZip`" `"$(Join-Path $OutputDir 'SHA256SUMS.txt')`" --verify-tag --title `"...`" --notes-file <본문.md>"
