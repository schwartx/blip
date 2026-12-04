# Blip

## 配置 Codex CLI 通知

当用户要求在 WSL 中把 Codex CLI 通知发到 Windows Blip 时，按 [README 的 Codex CLI 配置步骤](README.md#codex-cliwsl) 检查宿主机连通性、安装 `codex-blip` 并验证。使用当前 checkout 的绝对路径创建链接，保留用户原有的 `codex` 启动命令。

`scripts/codex-blip.sh` 转发交互界面实际发出的通知。迁移时只移除此前为 Blip 添加的全局 `notify` 和审批、提问 hooks，保留其他集成。旧入口可能在回合结束前或自动审批期间发出提醒。
