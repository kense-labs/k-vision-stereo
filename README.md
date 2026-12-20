# k-vision-stereo

K1789 · 双目深度 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

双目立体视觉三角测距深度映射器 Z = f * B / d，跳过零/负视差无效像素并按深度范围裁剪。

## 架构与安装

根门面 [`vision_stereo.k`](vision_stereo.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import vision_stereo;`：

```sh
k add kense-labs/k-vision-stereo --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](vision_stereo.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：焦距、基线与视差数组（含零视差与正视差）共 24 组状态。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
