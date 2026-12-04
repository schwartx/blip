# Blip

## 配置 Codex CLI 通知

当用户要求在 WSL 中把 Codex CLI 的回合完成提醒发到 Windows Blip 时，按 [README 的 Codex CLI 配置步骤](README.md#codex-cliwsl) 检查宿主机连通性、配置原生 `notify` 并验证。配置使用当前 checkout 中 `scripts/codex-notify-blip.sh` 的绝对路径。

原生 `notify` 发送回合完成提醒，可能略早于终端界面显示完成。迁移时只移除此前为 Blip 添加的审批、提问 hooks 和旧启动转发，保留其他集成。
