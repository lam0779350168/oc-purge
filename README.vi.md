# oc-purge — fork đã kiểm chứng trên OpenCode 2.6.6

Fork của [6zev/oc-purge](https://github.com/6zev/oc-purge) v0.5.0 (upstream, Apache-2.0). Repo gốc giữ nguyên; fork này chỉ thêm `install.sh` + tài liệu kiểm chứng.

## Đã kiểm chứng trên `@opencode/cli 2.6.6` (Linux, 2026-12-29)

- `msg="loading plugin" id=.../opencode/plugins/oc-purge entrypoint=file://.../src/index.js` — nạp thành công qua V2 API.
- Hook `session.hook("context")` chèn identity card (2151 bytes) vào system prompt.
- `permission.hook("evaluate")`: rule `{ "action": "shell", "resource": "echo *", "effect": "ask" }` → lệnh chạy luôn, không hỏi.
  Control (bỏ plugin): `permission requested: shell (...); auto-rejecting`.
- `purge_doctor`: `applied 7/10 pending 3 failed 0`; 7 tool `purge_*`, 5 command.

## Cài đặt

```bash
git clone https://github.com/lam0779350168/oc-purge.git
cd oc-purge
./install.sh
# -> ~/.config/opencode/plugins/oc-purge  (OpenCode V2 tự nạp)
```

Hoặc khai báo tường minh trong `~/.config/opencode/opencode.json`:

```json
{
  "plugins": [
    { "package": "/duong/dan/tới/oc-purge", "options": { "verbose": true } }
  ]
}
```

Kiểm tra: `opencode --standalone --print-logs --log-level info debug agents 2>&1 | grep 'loading plugin'`
restart OpenCode rồi gọi tool `purge_doctor` trong session.

Gỡ: `rm -rf ~/.config/opencode/plugins/oc-purge ~/.config/opencode/oc-purge`.
