# UnzipDict contributor instructions

- For local code indexes, check the full commit against `git rev-parse HEAD` and the UTC `generated_at` in `${XDG_STATE_HOME:-$HOME/.local/state}/project-indexes/<checkout-name>/latest.json`. Keep generated indexes private. Refresh through Topgrade's `Project Source Indexes` command when stale.
- Use synthetic fixtures in isolated temporary directories. Keep real archives, filenames, password lists and historical logs out of tests, diagnostics and commits.
- Keep password values out of diagnostic messages. Session diagnostics stay in memory.
