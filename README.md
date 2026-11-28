# MyApplication3

HarmonyOS Next 课程项目，实现一个带本地兜底数据的新闻列表页面。

## 功能

- 使用 NetworkKit 请求 `https://jsonplaceholder.typicode.com/posts`
- 请求期间保留中文模拟新闻，网络失败时仍可预览列表
- 展示加载状态、错误提示和重试按钮
- 使用 `Navigation`、`NavPathStack` 和 `NavDestination` 打开新闻详情
- 新闻实体、状态、卡片和详情页面均位于单个 `Index.ets` 文件中

## 环境

- DevEco Studio
- HarmonyOS API 26
- `compatibleSdkVersion`: `26.0.0`
- 目标设备：Mate 90 Pro 模拟器

## 运行

1. 使用 DevEco Studio 打开项目根目录。
2. 执行 `Build -> Clean Project`。
3. 确认运行配置为 `MyApplication3 / entry`。
4. 启动 API 26 模拟器并等待完全开机。
5. 同步项目后运行 `entry` 模块。

## 主要文件

- `entry/src/main/ets/pages/Index.ets`：页面、网络请求、状态管理和详情导航
- `entry/src/main/module.json5`：模块配置及网络权限
- `entry/src/main/resources/base/profile/main_pages.json`：首页路由
- `build-profile.json5`：SDK 和产品构建配置

## 构建验证

```powershell
& 'C:\Program Files\Huawei\DevEco Studio\tools\hvigor\bin\hvigorw.bat' `
  --mode module `
  -p product=default `
  -p module=entry@default `
  -p buildMode=debug `
  assembleHap `
  --no-daemon
```
