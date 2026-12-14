# push_github.ps1 — Tool tự động Add, Commit và Push lên GitHub
param(
    [string]$RemoteUrl = "",
    [string]$CommitMessage = "",
    [string]$Branch = "main"
)

$ErrorActionPreference = "Continue"

Write-Host "=== TOOL PUSH & COMMIT GITHUB ===" -ForegroundColor Cyan

# 1. Kiểm tra git
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host "[LOI] Chưa cài Git. Tải tại https://git-scm.com/downloads" -ForegroundColor Red
    exit 1
}

# 2. Khởi tạo repo nếu chưa có
if (-not (Test-Path ".git")) {
    Write-Host "[*] Khởi tạo Git repository mới..." -ForegroundColor Yellow
    git init
    git branch -M $Branch
}

# 3. Kiểm tra user.name và user.email
$gitName = git config user.name
$gitEmail = git config user.email
if (-not $gitName) {
    $inputName = Read-Host "Nhập git user.name (VD: Nguyen Van A)"
    git config user.name "$inputName"
}
if (-not $gitEmail) {
    $inputEmail = Read-Host "Nhập git user.email (VD: email@gmail.com)"
    git config user.email "$inputEmail"
}

# 4. Kiểm tra remote origin
$remotes = git remote
$existingRemote = if ($remotes -contains "origin") { git remote get-url origin } else { "" }
if (-not $existingRemote) {
    if (-not $RemoteUrl) {
        $RemoteUrl = Read-Host "Nhập URL repository GitHub (VD: https://github.com/user/repo.git)"
    }
    if (-not $RemoteUrl) {
        Write-Host "[LOI] Thiếu URL GitHub." -ForegroundColor Red
        exit 1
    }
    git remote add origin $RemoteUrl
    Write-Host "[+] Đã gắn remote origin: $RemoteUrl" -ForegroundColor Green
} else {
    Write-Host "[+] Đang dùng remote origin: $existingRemote" -ForegroundColor Green
}

# 5. Stage toàn bộ thay đổi
git add -A
$status = git status --short
if (-not $status) {
    Write-Host "[!] Không có thay đổi nào mới để commit." -ForegroundColor Yellow
    exit 0
}

Write-Host "`nCác file sẽ được commit:" -ForegroundColor Cyan
Write-Host $status

# 6. Commit
if (-not $CommitMessage) {
    $CommitMessage = Read-Host "`nNhập nội dung commit (Enter để dùng mặc định)"
    if (-not $CommitMessage) {
        $CommitMessage = "Update bai tap MIT App Inventor ($(Get-Date -Format 'yyyy-MM-dd HH:mm'))"
    }
}

git commit -m "$CommitMessage"

# 7. Push
Write-Host "[*] Đang push lên nhánh $Branch..." -ForegroundColor Yellow
git push -u origin $Branch

if ($LASTEXITCODE -eq 0) {
    Write-Host "`n[OK] Đã commit & push thành công lên GitHub!" -ForegroundColor Green
} else {
    Write-Host "`n[LOI] Push thất bại. Kiểm tra lại quyền đăng nhập GitHub hoặc URL repo." -ForegroundColor Red
    exit 1
}
