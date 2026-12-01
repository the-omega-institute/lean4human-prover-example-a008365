# 本书库的项目规则

本文件归本书库所有，模板更新不会覆盖它；`CLAUDE.md` 会引入它。在这里写只适用于本书库的约定，例如：

- 目标读者与文风；
- 术语表与译名约定；
- 本书库额外的发布或评审流程。

（模板仓库自身没有额外规则。）

## #4 正向证明检查候选

`integration/4-positive-proof-gate` 的工作流文件用于同仓库的独立规则源引用。现行
Mathesis 布局仅允许两份导出的证明工作流进入论文树。把
`.github/workflows/paper-positive-proof.yml` 固定到独立源提交，可以让 `main`
继续通过布局检查，并保留上游检查和回执发布。登记及本地静态检查命令见
[proof-gate.json](.chrono-harness/proof-gate.json)。

`Mathesis positive proof` 从 GitHub PR 合并提交核对两个父提交，以第一父提交读取
`lean/targets.json` 中唯一 `ready` 的命题。它用固定 Mathesis checker 计算目标、原文、
证明输入和环境的绑定，在原有离线沙箱执行一次 `paper-verify`，最后要求
`paper-aggregate` 输出 `proved`。原始计划、回执和内核日志保存在本次运行中。
完成前还会从 GitHub 读取当前 PR，重新核对 base 和 head。

当前核心固定版本为 `55048672a6a06975ea8b588e2d4e93f374581cda`。上游工作流无
`workflow_call` 入口。当前上传的回执没有面向另一条 required workflow 的同步接口，
单靠检查名称也无法固定原生产工作流的执行提交。现有上游贡献检查与此规则同时启用时，
两条工作流各执行一次内核检查。发布版若提供可验证的同步复用接口，部署前按实际接口复核。

### 部署与验收

1. 完成发布版 Mathesis 的安装，并在受保护的基线按 #3 登记唯一真实命题。核对
   `harness.lock.json` 中的 checker 提交、`lean/targets.json` 的 checker 提交、
   两份上游工作流和环境锁来自同次安装。若发布版更换 checker 提交，更新本规则源
   固定值并重做验收。空清单、待准备命题及多目标均检查失败。
2. 由调用方选择可读取的同仓库来源提交。组织规则只在仓库 ID `1479728351`
   的 `refs/heads/main` 生效。`workflows` 项使用同一 `repository_id`、
   `.github/workflows/paper-positive-proof.yml`、完整 `sha`。核对 GitHub 实际采用
   这份定义，且普通证明贡献者无旁路。现有检查和发布入口照常工作。工作流支持普通
   PR 合并，启用 merge queue 需要先验证 `merge_group` 对应的可信输入和检查语义。
3. 在实际 GitHub 上记录正例和改题负例的 PR 号、head、base、合并测试 SHA、规则源
   SHA、工作流运行及 attempt、合并状态。检查 head 更新和基线移动后失效，即使同名
   普通作业成功也不能满足该规则。若规则不能自动使旧基线失效，启用并实测此仓库的
   严格分支时效要求。另核对同仓库源 SHA 固定、fork PR、跳过或取消时仍阻止合并。
4. 当前核心要求 GitHub 事件的目标分支与仓库默认分支一致。同仓库的普通副分支
   不能作为真实正例入口。真实命题暂无证明时，对已知命题的 GitHub 正例需要发布版
   支持隔离验收分支，或调用方提供符合该约束的隔离验收环境。正式目标保持待证。
