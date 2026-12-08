# QQ 9.9.36 安装包（分卷存档）

## 这是什么

腾讯 QQ Windows 客户端 **9.9.36-53644** 的官方安装包，330,446,512 字节。

## 为什么要留它

NapCat 4.18.38 支持的 Windows QQ **上限就是 9.9.36-53644**。更高版本（9.9.37 / 9.9.38）会让注入触发「文件已损坏，请重新安装 QQ」然后退出。

而 QQ 安装器在升级时会执行 `clearOldVersions`，把旧版本目录连同安装包一起删掉。上游 NapCat 又已终止（2026-11-10），没有渠道重新适配。

**所以这个安装包是恢复链上不可或缺的一环**：NapCat 文件（本仓库其余部分）+ QQ 9.9.36 安装包 = 完整可恢复。

## 为什么是分卷

GitHub 单文件硬限制 100 MB，原包 315 MB 放不进去，所以切成 4 卷：

| 文件 | 大小 |
|---|---|
| `QQ_9.9.36_x64.exe.part_aa` | 90 MB |
| `QQ_9.9.36_x64.exe.part_ab` | 90 MB |
| `QQ_9.9.36_x64.exe.part_ac` | 90 MB |
| `QQ_9.9.36_x64.exe.part_ad` | 46 MB |

## 合并方法

### Linux / macOS / Git Bash

```bash
cat QQ_9.9.36_x64.exe.part_* > QQ_9.9.36_x64.exe
md5sum QQ_9.9.36_x64.exe
```

### Windows CMD

```cmd
copy /b QQ_9.9.36_x64.exe.part_aa + QQ_9.9.36_x64.exe.part_ab + QQ_9.9.36_x64.exe.part_ac + QQ_9.9.36_x64.exe.part_ad QQ_9.9.36_x64.exe
```

### Windows PowerShell

```powershell
$parts = Get-ChildItem .\QQ_9.9.36_x64.exe.part_* | Sort-Object Name
$out = [System.IO.File]::Create("$PWD\QQ_9.9.36_x64.exe")
foreach ($p in $parts) {
    $in = [System.IO.File]::OpenRead($p.FullName)
    $in.CopyTo($out)
    $in.Close()
}
$out.Close()
```

## 校验

合并后**必须**核对：

```
大小：330,446,512 字节
MD5 ：518774e5d1010c72c7e457ea4ac972d5
```

```powershell
(Get-FileHash .\QQ_9.9.36_x64.exe -Algorithm MD5).Hash.ToLower()
```

对不上就别装，说明某卷下载/合并出问题了。

## 安装注意

- 装的时候**别改安装路径**（自定义目录曾导致装出缺 `QQNT.dll` 的残包）
- 安装器如果问「是否卸载 QQ 9.9.36」，同意，它指的是旧的登记记录
- 装完立刻把 `versions\config.json` 的 `curVersion` 锁死并设只读，否则过两天又自动升到 9.9.38
- 详细流程见本仓库根目录 `README.md`
