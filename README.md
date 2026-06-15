# code-delivery-gate

给 Cursor/Reasonix Agent 套的**代码交付质量门**——写代码先立计划，交付前必须自查。

核心是八条行为守则，贯穿每个代码任务：

```
查接口（别猜）→ 问确认（别拍）→ 问业务（别脑补）
→ 复用现有（别造轮子）→ 主动测试（别跳过）
→ 遵循规范（别破坏架构）→ 不懂就说（别装懂）
→ 谨慎重构（别瞎改）
```

## 五个阶段的交付流程

| 阶段 | 时机 | 产出 |
|------|------|------|
| **零** | 写代码前 | `docs/delivery/logs/YYYY-MM-DD-任务.md`（计划 + 逻辑链） |
| **一** | 交付前 | 清理多余代码（死 import、旧注释、自创轮子） |
| **二** | 阶段一后 | 对照日志逐环自查，回填 §4 结论 |
| **三** | 阶段二后 | lint / build / test / run 四件套 |
| **四** | 全部完成后 | 更新 `docs/PROJECT.md` |
| **交付** | 上述全过 | 交付摘要 + 改动清单 |

## 安装

### Cursor

```powershell
.\install\apply-global-user-rule.ps1
```

或手动：复制 `.cursor/skills/code-delivery-gate/` 下的模板，在 Cursor Settings → Rules → User Rules 粘贴生效。

### Reasonix（本仓库已全局生效）

检测到代码任务时自动触发 `run_skill("code-delivery-gate")`，弹窗让你选启用/跳过。纯问答、只读不触发。

## 文件结构

```
.cursor/skills/code-delivery-gate/
├── SKILL.md                          # 核心剧本
├── USER-RULE.md                      # Cursor User Rules
├── templates/
│   ├── UPDATE-LOG-TEMPLATE.md        # 阶段零模板
│   └── PROJECT-DOC-TEMPLATE.md       # 阶段四模板
├── example.md                        # 项目文档样例
└── ops/RUNBOOK.md                    # 运维检查清单
install/                              # 一键部署脚本
```

## 许可

MIT。用就完事了。
