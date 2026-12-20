# k-video-mpegts

K1585 · 传输流复用 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K MPEG-TS 188 字节传输流分组解析器，逐包核对 0x47 同步字节、提取 13 位 PID 并拒绝截断尾包。

## 架构与安装

根门面 [`video_mpegts.k`](video_mpegts.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import video_mpegts;`：

```sh
k add kense-labs/k-video-mpegts --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](video_mpegts.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：同步字节、包数量(0..3)与尾包截断共 24 组 MPEG-TS 验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
