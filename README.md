# MapleFox Windows Cursors

完整 15 个 Windows 系统状态静态 `.cur` 鼠标指针套装，主角是我的原创角色（OC）**MapleFox** 🐾

- 每个 `.cur` 文件内嵌 `32×32`、`48×48`、`64×64` 三种尺寸（32-bit BGRA 真彩色透明通道）
- 按 512px 画布精确换算点击热点（`hotspot`），`15_Link.cur` 使用呆毛尖端作为点击点
- 自带 PowerShell 一键安装 / 还原脚本，**无需管理员权限**，立即生效

## 预览 / Preview

### 全套 15 个状态（含透明底与红十字热点标示）
![MapleFox Cursors All 15](assets/preview_all_15.png)

### 48px 浅色 / 深色背景实机效果
![MapleFox Cursors 48px Preview](assets/preview_48px.png)

## 安装方法（无需管理员权限）

1. 下载本仓库（`Code → Download ZIP` 解压，或 `git clone`）到一个**不会轻易移动或删除**的目录。
2. 在该目录下打开 PowerShell，执行：

```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

脚本仅修改当前用户注册表 `HKCU:\Control Panel\Cursors`，自动将你原有的方案备份到 `backup_cursors.json`，并调用系统 API 立即生效。

> 也可以在「设置 → 蓝牙和其他设备 → 鼠标 → 其他鼠标设置 → 指针」中看到名为 **MapleFox** 的方案（支持调整指针大小，`32/48/64` 多尺寸均已内嵌）。

## 卸载 / 还原

```powershell
powershell -ExecutionPolicy Bypass -File .\uninstall.ps1
```

会优先从 `backup_cursors.json` 恢复你之前的指针方案；如果找不到备份文件，则恢复为 Windows 默认方案。

## 目录结构

```text
maplefox-cursors/
├── assets/         # 预览图
├── cursors/        # 15 个多尺寸 .cur 指针文件
├── install.ps1     # 一键安装脚本（免管理员权限）
├── uninstall.ps1   # 一键还原脚本
├── LICENSE         # 双协议说明（代码 MIT / 美术资源仅限个人非商用）
└── README.md
```

## 15 个状态映射表

| 文件 | Windows 状态 | 热点（基于 512px 画布） |
|---|---|---|
| `01_Normal.cur` | 正常选择 (`Arrow`) | `[25, 25]`（箭头尖端） |
| `02_Help.cur` | 帮助选择 (`Help`) | `[25, 25]`（箭头尖端） |
| `03_Working.cur` | 后台运行 (`AppStarting`) | `[35, 34]`（箭头尖端） |
| `04_Busy.cur` | 忙碌 (`Wait`) | `[256, 256]`（正中心） |
| `05_Precision.cur` | 精确选择 (`Crosshair`) | `[256, 256]`（正中心） |
| `06_Text.cur` | 文本选定 (`IBeam`) | `[256, 256]`（正中心） |
| `07_Handwriting.cur` | 手写 (`NWPen`) | `[42, 41]`（笔尖） |
| `08_Unavailable.cur` | 不可用 (`No`) | `[256, 256]`（正中心） |
| `09_Vertical.cur` | 垂直调整 (`SizeNS`) | `[256, 256]`（正中心） |
| `10_Horizontal.cur` | 水平调整 (`SizeWE`) | `[256, 256]`（正中心） |
| `11_Diagonal1.cur` | 对角线调整 1 (`SizeNWSE`) | `[256, 256]`（正中心） |
| `12_Diagonal2.cur` | 对角线调整 2 (`SizeNESW`) | `[256, 256]`（正中心） |
| `13_Move.cur` | 移动 (`SizeAll`) | `[256, 256]`（正中心） |
| `14_Alternate.cur` | 备用选择 (`UpArrow`) | `[255, 41]`（顶端尖） |
| `15_Link.cur` | 链接选择 (`Hand`) | `[252, 26]`（呆毛尖端） |

## 许可协议 / License

详见 [LICENSE](LICENSE)：

- **脚本代码（`install.ps1`、`uninstall.ps1`）**：基于 **MIT License** 开源。
- **MapleFox 角色形象与美术资源（`cursors/`、`assets/`）**：版权归作者所有，**仅限个人非商用桌面使用**，未经授权禁止商用、二改或二次分发。
