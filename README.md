# k-geometry-csg

K1828 · 实体布尔建模 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

三维轴对齐实体 CSG 布尔运算（并集/交集/差集），基于容斥原理精确计算组合体积，拒绝非法操作码或退化零体积实体。

## 架构与安装

根门面 [`geometry_csg.k`](geometry_csg.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import geometry_csg;`：

```sh
k add kense-labs/k-geometry-csg --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](geometry_csg.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：并/交/差/非法操作码与重叠/分离立方体共 24 组 CSG 布尔验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
