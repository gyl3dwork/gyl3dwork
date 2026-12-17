Add-Type -AssemblyName System.Drawing

$W = 1280; $H = 640
$bmp = New-Object System.Drawing.Bitmap($W, $H)
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::ClearTypeGridFit
$g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic

# 背景：深蓝渐变
$rect = New-Object System.Drawing.Rectangle(0, 0, $W, $H)
$bg = New-Object System.Drawing.Drawing2D.LinearGradientBrush($rect, [System.Drawing.Color]::FromArgb(255,10,18,32), [System.Drawing.Color]::FromArgb(255,21,34,56), 25.0)
$g.FillRectangle($bg, $rect)

# 网格线
$gridPen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(16,255,255,255), 1)
for ($x = 0; $x -lt $W; $x += 40) { $g.DrawLine($gridPen, $x, 0, $x, $H) }
for ($y = 0; $y -lt $H; $y += 40) { $g.DrawLine($gridPen, 0, $y, $W, $y) }

# 左侧强调条
$accent = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255,59,130,246))
$g.FillRectangle($accent, 0, 0, 6, $H)

function New-Font($name, $size, $style) {
    New-Object System.Drawing.Font($name, $size, $style, [System.Drawing.GraphicsUnit]::Pixel)
}
$fTitle  = New-Font "Microsoft YaHei UI" 78 ([System.Drawing.FontStyle]::Bold)
$fSub    = New-Font "Microsoft YaHei UI" 32 ([System.Drawing.FontStyle]::Regular)
$fLine   = New-Font "Microsoft YaHei UI" 21 ([System.Drawing.FontStyle]::Regular)
$fSmall  = New-Font "Microsoft YaHei UI" 17 ([System.Drawing.FontStyle]::Regular)
$fCap    = New-Font "Microsoft YaHei UI" 15 ([System.Drawing.FontStyle]::Regular)

$bWhite = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255,241,245,249))
$bBlue  = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255,147,197,253))
$bGray  = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255,148,163,184))
$bDim   = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255,100,116,139))

$g.DrawString("ManualCTK", $fTitle, $bWhite, 68, 138)
$g.DrawString("桥梁施工结构验算工具箱", $fSub, $bBlue, 72, 244)
$g.DrawString("模板支架  ·  双排作业架  ·  型钢悬挑架  ·  受弯构件", $fLine, $bGray, 74, 300)
$g.DrawString("依据 GB 55001-2021 / JGJ 130-2011 / JT/T 1516-2024 / JGJ 162-2008", $fSmall, $bDim, 74, 336)

# 分隔线
$linePen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(60,148,163,184), 1)
$g.DrawLine($linePen, 74, 384, 620, 384)

$g.DrawString("Windows 桌面程序  ·  .NET 8  ·  WPF  ·  离线授权", $fSmall, $bGray, 74, 452)
$g.DrawString("导出 Word 计算书  ·  图形可另存 PNG 附于计算书后", $fSmall, $bDim, 74, 484)
$g.DrawString("github.com/gyl3dwork/gyl3dwork.github.io", $fSmall, $bDim, 74, 560)

# 右侧截图面板
$shotPath = Join-Path $PSScriptRoot "shots\module-beam.png"
$shot = [System.Drawing.Image]::FromFile($shotPath)
$panelW = 560
$panelH = [int]($panelW * $shot.Height / $shot.Width)
$px = 1280 - $panelW - 56
$py = [int](($H - $panelH) / 2) - 16

$shadow = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(70,0,0,0))
$g.FillRectangle($shadow, $px + 10, $py + 12, $panelW, $panelH)

$g.DrawImage($shot, $px, $py, $panelW, $panelH)
$frame = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(90,147,197,253), 1)
$g.DrawRectangle($frame, $px, $py, $panelW, $panelH)
$g.DrawString("受弯构件：两级结果口径 + 按材质切换的规范验算", $fCap, $bDim, $px, $py + $panelH + 14)

$out = Join-Path $PSScriptRoot "shots\cover.png"
$bmp.Save($out, [System.Drawing.Imaging.ImageFormat]::Png)

$shot.Dispose(); $g.Dispose(); $bmp.Dispose()
"已生成 $out"