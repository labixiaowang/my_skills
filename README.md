# My AI Skills Hub — IC 学习 · 数字芯片全流程工程 · 研发项目管理

个人跨平台 AI Agent 技能库（兼容 **Claude Code**、**OpenAI Codex**、**Google Antigravity**、**Cursor** 等支持 `SKILL.md` 规范的工具），共收录 **19 个技能**，分为三大模块：

---

## 一、IC / AI Infra / EDA 互动学习技能（4 个）

默认中文互动带读讲解，首次出现术语保留英文，支持诊断出题与逐周期推导：

| Skill 目录 | 方向 | 示例唤醒指令 |
| :--- | :--- | :--- |
| [`digital-ic`](digital-ic/SKILL.md) | 数字 IC 设计推理与微架构 | `$digital-ic 用逐周期表解释 MAC 流水线的反压。` |
| [`analog-ic`](analog-ic/SKILL.md) | 模拟 CMOS 电路分析与设计 | `$analog-ic 从偏置点推导共源级增益。` |
| [`ai-infra`](ai-infra/SKILL.md) | GPU / 算子与 Roofline 性能分析 | `$ai-infra 从向量加法推导 Roofline 上界。` |
| [`eda`](eda/SKILL.md) | 综合、STA 时序与工具报告解读 | `$eda 带我手算 setup 和 hold slack。` |

---

## 二、数字 IC 全流程工程实战技能（9 个，源自 `hdl-tools/digital-chip-design-agents`）

覆盖从芯片架构评估、前端可综合 RTL、验证回归、综合/LEC/STA、DFT 可测性设计到物理设计 GDSII 的完整工业门控规范：

| Skill 目录 | 阶段与核心职责 |
| :--- | :--- |
| [`pipeline-orchestration`](pipeline-orchestration/SKILL.md) | 跨阶段总控编排、`design_state.json` 状态机与验证↔RTL 修复闭环 |
| [`architecture`](architecture/SKILL.md) | 微架构探索、PPA 建模、`clock_power_budget` 时钟门控预算与风险签核 |
| [`rtl-design`](rtl-design/SKILL.md) | 可综合 SystemVerilog 规范、Lint、CDC、低功耗 ICG 与扫描就绪检查（含 `check_design_inputs.py`） |
| [`functional-verification`](functional-verification/SKILL.md) | 功能验证计划、多仿真器（Verilator/VCS/Xcelium）可移植回归与覆盖率分析 |
| [`memory-ip-design`](memory-ip-design/SKILL.md) | SRAM / 寄存器堆选型、冗余修复预算与多视图集成交付 |
| [`logic-synthesis`](logic-synthesis/SKILL.md) | Design Compiler / Genus / Yosys 逻辑综合、SDC 校验与 Formality LEC |
| [`dft`](dft/SKILL.md) | Shift-Left 扫描就绪审计、扫描链插入、MBIST/JTAG 与 TetraMAX/Tessent ATPG |
| [`sta`](sta/SKILL.md) | PrimeTime / OpenSTA 多工艺角静态时序分析、SPEF 寄生反标检查与 ECO 收敛 |
| [`physical-design`](physical-design/SKILL.md) | Innovus / ICC2 / OpenROAD 全流程布局布线（Floorplan → PDN → CTS → Route → GDSII） |

---

## 三、研发产品与项目管理技能（6 个，源自 `deanpeters/Product-Manager-Skills`）

适用于芯片项目经理 / 技术负责人的阶段排期、任务拆分、规格定义与交付门控评审：

| Skill 目录 | 核心用途 |
| :--- | :--- |
| [`sprint-planning`](sprint-planning/SKILL.md) | 目标先行（Goal First）的阶段排期、真实产能评估与前置依赖/风险暴露 |
| [`release-readiness`](release-readiness/SKILL.md) | 阶段/版本交付前七项门控审查（测试、监控、回退方案、未验证项）与 Go/Hold 判定 |
| [`prd-development`](prd-development/SKILL.md) | 结构化需求规格文档（PRD）编写与验收标准定义 |
| [`roadmap-planning`](roadmap-planning/SKILL.md) | 跨阶段技术/课题路线图规划与里程碑排序 |
| [`prioritization-advisor`](prioritization-advisor/SKILL.md) | 需求、架构特性与技术债优先级评估框架 |
| [`epic-breakdown-advisor`](epic-breakdown-advisor/SKILL.md) | 复杂大模块/里程碑拆分为可独立交付验收的纵向切片 |

---

## 一键安装（任何 Mac / Linux 服务器通用）

克隆本仓库后运行自带的 `install.sh` 即可自动安装全部 19 个技能（每个目录均同时保留了 `SKILL.md` 辅助脚本与 Codex `agents/openai.yaml`）：

```bash
git clone https://github.com/labixiaowang/my_skills.git
cd my_skills

./install.sh          # 自动检测并安装到本机已有的 Claude Code / Codex / Antigravity
./install.sh all      # 强制同时安装到 ~/.claude/skills、~/.codex/skills、~/.gemini/config/skills
./install.sh claude   # 仅安装到 Claude Code
./install.sh codex    # 仅安装到 OpenAI Codex
./install.sh gemini   # 仅安装到 Antigravity
```

## 致谢与许可
- 数字 IC 工程类技能精选自 [hdl-tools/digital-chip-design-agents](https://github.com/hdl-tools/digital-chip-design-agents)（MIT License）。
- 产品与项目管理类技能精选自 [deanpeters/Product-Manager-Skills](https://github.com/deanpeters/Product-Manager-Skills)（MIT License）。
