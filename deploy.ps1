# 一键部署脚本 - 推送到 GitHub 并部署到 Vercel
# 使用方法：在 PowerShell 中运行此脚本

param(
    [Parameter(Mandatory=$true)]
    [string]$GitHubUsername
)

$ErrorActionPreference = "Stop"

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Agency Agents 一键部署工具" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# 项目路径
$ProjectPath = "d:\个人护理2022年产品\个人护理2022年产品\Dennis Tang\软件工具\agency-agents"

# 检查是否在正确的目录
if (-not (Test-Path "$ProjectPath\index.html")) {
    Write-Host "[X] 错误：找不到 index.html 文件" -ForegroundColor Red
    Write-Host "请确认路径正确: $ProjectPath" -ForegroundColor Yellow
    exit 1
}

Write-Host "[1/4] 正在初始化 Git 仓库..." -ForegroundColor Yellow
Set-Location $ProjectPath

# 检查是否已有 git 仓库
if (-not (Test-Path .git)) {
    git init
    Write-Host "      ✓ Git 仓库已初始化" -ForegroundColor Green
} else {
    Write-Host "      ✓ Git 仓库已存在" -ForegroundColor Green
}

Write-Host ""
Write-Host "[2/4] 正在添加文件..." -ForegroundColor Yellow
git add .
Write-Host "      ✓ 文件已添加" -ForegroundColor Green

Write-Host ""
Write-Host "[3/4] 正在提交..." -ForegroundColor Yellow
git commit -m "Initial commit: AI Agent智库页面" --allow-empty 2>$null
Write-Host "      ✓ 提交完成" -ForegroundColor Green

Write-Host ""
Write-Host "[4/4] 正在推送到 GitHub..." -ForegroundColor Yellow
Write-Host "      仓库地址: https://github.com/$GitHubUsername/agency-agents" -ForegroundColor Cyan

# 检查远程仓库
$remote = git remote get-url origin 2>$null
if ($remote) {
    git remote remove origin
}

git remote add origin "https://github.com/$GitHubUsername/agency-agents.git"
git branch -M main

try {
    git push -u origin main
    Write-Host "      ✓ 推送成功！" -ForegroundColor Green
} catch {
    Write-Host "      ! 推送可能需要身份验证" -ForegroundColor Yellow
    Write-Host "      请根据提示输入 GitHub 用户名和密码（或 Token）" -ForegroundColor Yellow
    git push -u origin main
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  部署完成！" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "下一步：部署到 Vercel" -ForegroundColor Cyan
Write-Host "1. 访问 https://vercel.com/new" -ForegroundColor White
Write-Host "2. 导入刚刚创建的 agency-agents 仓库" -ForegroundColor White
Write-Host "3. 点击 Deploy，等待 1-2 分钟" -ForegroundColor White
Write-Host ""
Write-Host "或者我帮你继续配置 Vercel 自动部署..." -ForegroundColor Yellow

# 保持窗口打开
Read-Host "按 Enter 键退出"
