# A008365 · Detlefs 猜想的 Lean 否证

本仓使用 Mathesis 用 Lean 判定维护者登记的一个命题是否成立。克隆后，在仓库根目录用 `./tbook template status` 查看书库和 Mathesis 两层的安装状态。

## Detlefs 的 OEIS A008365 猜想

OEIS A008365 的名称给出定义（`%N`）。

> 13-rough numbers: positive integers that have no prime factors less than 13.

Gary Detlefs 在 2011 年 12 月 30 日写下原始猜想（`%C`）。

> Conjecture: Numbers n such that n^24 is congruent to {1,421,631,841} mod 2310.

对每个正整数 $n$，$n$ 的每个素因子都至少为 $13$，当且仅当 $n^{24}$ 除以 $2310$ 的余数属于 $\{1,421,631,841\}$。这就是完整命题 $P$。$1$ 没有素因子，因而满足左侧。正整数范围排除 $0$。[OEIS A008365 原文](https://oeis.org/A008365/internal)

这是一项历史重演。Eiver Rodríguez 在 OEIS 记载了反例 $n=17$，其余数为 $1681$。Trureturing 已将该反证冻结为 `theorem result : ¬ claim`。本示例沿用 2011 年的原始命题，演示 Mathesis 如何核验并记录反证。示例无研究贡献积分。[冻结声明](https://github.com/the-omega-institute/trureturing/blob/8a24ea4e79de962725aab9d9b49cc605fcc211d8/D5/S0/Certificates/DetlefsRoughResidueCharacterizationRefutation.lean#L25-L56)

## 初始化与本地检查

仓库已安装 Mathesis 工作区。新检出可直接运行布局检查。维护者需要重建安装文件时，可重跑同一条初始化命令。

```sh
bash docs/layer-mathesis/mathesis harness-setup --repository the-omega-institute/lean4human-prover-example-a008365 --branch main
bash docs/layer-mathesis/mathesis check --layout-only
```

初始化生成 `lean/targets.json` 并固定 Lean 和 Mathlib 环境。登记表为空时，安装报告为 `workspace-installed`、`research_ready: false`。维护者登记并开放唯一命题后才接受证明。登记后，解答可以暂空，结论为待定。Lean 验证原命题后记为成立（`proved`），验证同一命题的否定后记为不成立（`disproved`）。编译失败时仍为待定。

## 本地样稿与 Lean demo

- `docs/layer-mathesis/manuscript/note.tex` 是 Mathesis 的 LaTeX 样稿。复制到自己的写作目录，填写实际作者、陈述和参考文献。
- `lean/demo/` 是初始化安装的独立 Lean 练习。已安装 Lean 的贡献者可以在该目录运行 `lake exe cache get && lake build Solution`，编译示例解答。练习中的命题和解答只用于演示。

## 提交证明

1. 从 `lean/targets.json` 找到已开放的命题 ID 与原文定位，并阅读 `lean/targets/<id>/Target.lean`。
2. 可在仓库根目录运行 `bash docs/layer-mathesis/mathesis harness paper-prepare . <id>` 生成供编辑器使用的 Lake 工作区。将 `<id>` 换成登记表中的 ID。
3. 在 `lean/proofs/<id>/Solution.lean` 导入 `Target`，选择一个方向。证明原命题时声明 `wishpool_solution : wishpool_target_prop`，否证时声明 `wishpool_disproof : ¬ wishpool_target_prop`。给出反例时，用它推出原命题的否定。需要辅助模块时放在 `lean/proofs/<id>/Modules/`。
4. 向 `main` 发起仅含解答及所需辅助模块的 PR，并查看当前提交的 **Mathesis paper proof** 检查结果。

具体示例见 [Mathesis 解答提交指南](lean/PROOF_SUBMISSION.md)。提交前可查阅仓库的 [贡献与协作规范](CONTRIBUTING.md)。
