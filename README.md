# Codex 原创加载页

这是一个 Windows 启动包装器。它先显示原创蓝色线稿动画，再打开已安装的 Codex 桌面应用。

## 使用

1. 下载整个仓库，保持文件夹结构不变。
2. 右键 `install-shortcut.ps1`，选择使用 PowerShell 运行。
3. 从桌面或开始菜单打开 `Codex`。

也可以直接运行 `launch-codex.ps1`。它会显示加载页、启动 Codex，并在 Codex 窗口出现后关闭加载页。

## 设计说明

`original-wallpaper.svg` 是为这个项目重新绘制的原创线稿。它没有使用 Wallpaper Engine 原图、原人物或原作者的路径数据。线条使用 SVG 路径动画逐段显现，因此启动时会有真实的逐线绘制效果。

Windows 的 Codex 安装包由系统签名管理。这个项目通过启动快捷方式接入加载页，不修改 Codex 安装文件，应用更新后也更容易继续使用。

## License

MIT. 原创 SVG、HTML、HTA 和 PowerShell 文件可自由使用和修改。
