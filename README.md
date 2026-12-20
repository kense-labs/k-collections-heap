# k-collections-heap

K0083 · 优先队列 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

整数二叉最小堆，容量 256，保留重复元素。

## 架构与安装

公开接口与实现位于 [`collections_heap.k`](collections_heap.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import collections_heap;`：

```sh
k add kense-labs/k-collections-heap --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](collections_heap.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：枚举所有长度四的三值序列并逐次和线性最小值对照，含第五次空弹出。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
