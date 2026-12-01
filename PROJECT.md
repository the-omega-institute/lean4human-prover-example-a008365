# 本书库的项目规则

本文件归本书库所有，模板更新不会覆盖它；`CLAUDE.md` 会引入它。在这里写只适用于本书库的约定，例如：

- 目标读者与文风；
- 术语表与译名约定；
- 本书库额外的发布或评审流程。

（模板仓库自身没有额外规则。）

## #4 正向证明检查

Mathesis 布局将 `.github/workflows/paper-proof.yml` 和
`paper-publish.yml` 标为论文工作区的工作流。组织规则从独立来源提交读取
`.github/workflows/paper-positive-proof.yml`。论文的 `main` 保存本指南和
检查登记，来源提交保存工作流 YAML。
[Chrono Harness 检查登记](lean/engineering/proof-gate.json)

GitHub 的普通 PR 事件提供 base、head 和测试合并提交。检查取回
`refs/pull/<number>/merge`，核对提交及其两个父提交，只检出 base。
固定 checker 从 base 读取唯一 `ready` 的目标、原文与固定环境，并从 head
的 Git 对象读取证明。它在 Mathesis 离线沙箱执行 `paper-verify`，以
`paper-aggregate PLAN RECEIPT` 的纯文本输出 `proved` 为通过条件，并核对内核日志摘要。
通过前重新读取 PR，核对当前 base、head 和测试合并 SHA。

固定的核心版本为 `55048672a6a06975ea8b588e2d4e93f374581cda`。上游贡献工作流
独立产生 `paper-proof-<PR>-<attempt>` 回执，回执发布器异步消费它。上游工作流
没有 `workflow_call` 或同步回执交付入口。正向检查在同一次必需工作流运行内取得
自己的原始回执，因此两个工作流同时运行时，各构建一次环境并执行一次内核检查。

### 生效顺序

1. 使用发布版安装 #2 的空工作区，再走既有受控维护入口完成 #3 的原文与命题登记。
   将本指南和检查登记合入 `main`。通过 Mathesis 布局检查，核对
   `docs/layer-mathesis/harness/harness.lock.json`、`lean/targets.json`、
   固定环境和两份上游工作流。checker 固定版本变化时，更新规则源并重做验收。
2. 发布可被 GitHub Actions 读取的独立规则源。组织规则的 `workflows` 项填写规则
   源的 `repository_id`、工作流 `path` 和完整 `sha`，以 GitHub 实际运行的来源为准。
   生产规则只覆盖仓库 ID `1479728351` 的 `refs/heads/main`。待安装和登记合入后
   再启用。空清单、准备中的目标和维护 PR 均无法取得正向通过。启用后的维护走仓库既有
   受控入口。当前部署使用普通 PR 合并。
3. 核实规则强制检查当前测试合并提交，并对更新 head 或 base 后的旧运行判为失效。
   如平台仍认可旧基线上的结果，部署时使用仓库已有的严格时效规则并实测。
   核对普通贡献者的合并约束，以及 fork PR、缺失或取消的运行。
   [GitHub 规则工作流说明](https://docs.github.com/en/enterprise-cloud@latest/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/available-rules-for-rulesets#require-workflows-to-pass-before-merging)

### 独立 PR 验收

在有组织规则权限的隔离验收仓库安装同一发布版，使用自己的默认分支 `main`。
以现有 Mathesis `add-zero` 流程样例为唯一目标，提交原文、准备材料及独立审计，
按正常维护入口登记为 `ready`，保持 `lean/proofs/add-zero/` 无解答。
为该仓库的 `main` 应用单独的规则，指向与生产部署相同的工作流源路径和完整 SHA。
checker 要求 PR 目标分支与事件的默认分支一致，因此普通副分支无法承担此验收。
[固定的数学样例](https://github.com/the-omega-institute/mathesis/tree/55048672a6a06975ea8b588e2d4e93f374581cda/sdk/proof-harness/tests/fixtures/paper)

- 正例 PR 只添加 `lean/proofs/add-zero/Solution.lean`，以 `Nat.add_zero` 证明
  `∀ n : Nat, n + 0 = n`。记录内核日志、原始回执和 `proved`，核对真实规则允许合并。
- 从同一验收基线开负例 PR，把目标改成 `True`，并提交对应的平凡证明。要求
  `paper-plan` 拒绝该变更，核对真实规则阻止合并。验收基线保留到两个结果均取得。
- 记录每次 PR 的 base、head、测试合并 SHA、工作流来源 SHA、run ID、attempt 和
  规则判定。正反两例完成后检查实际合并范围与相应 SHA。正式命题的待证状态以生产
  清单和证明目录为准。
