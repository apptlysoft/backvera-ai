#!/usr/bin/env bash
# Builds the ZIP that is uploaded at https://platform.openai.com/plugins (ChatGPT and
# Codex share one plugin directory). Output: dist/backvera-openai-<version>.zip
# Usage: scripts/build-openai-zip.sh   (needs python3)
set -euo pipefail
cd "$(dirname "$0")/.."

scripts/check.sh

# OpenAI's upload refuses packages with lifecycle hooks or app references
for refused in hooks .app.json; do
    if [ -e "$refused" ]; then
        echo "x $refused cannot be part of a submitted plugin" >&2
        exit 1
    fi
done

python3 - <<'PY'
import json, pathlib, zipfile

version = json.loads(pathlib.Path('.codex-plugin/plugin.json').read_text())['version']
out = pathlib.Path(f'dist/backvera-openai-{version}.zip')
out.parent.mkdir(exist_ok=True)
files = [pathlib.Path(p) for p in ('.codex-plugin/plugin.json', '.mcp.json', 'AGENTS.md', 'LICENSE', 'README.md', 'assets/icon.png')]
files += sorted(p for p in pathlib.Path('skills').rglob('*') if p.is_file() and p.name != '.DS_Store')
with zipfile.ZipFile(out, 'w', zipfile.ZIP_DEFLATED) as archive:
    for path in files:
        archive.write(path, path.as_posix())
print('Built', out.as_posix())
PY
