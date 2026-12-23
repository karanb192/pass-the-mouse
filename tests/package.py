"""Check the two catalogs against the files a client would receive."""
import json
from pathlib import Path


def read(path):
    return json.loads(Path(path).read_text())


claude, = read(".claude-plugin/marketplace.json")["plugins"]
codex, = read(".agents/plugins/marketplace.json")["plugins"]
assert claude["source"] == codex["source"]["path"]
plugin = Path(claude["source"])
metadata = read(plugin / "plugin.json")
other = read(plugin / ".claude-plugin/plugin.json")
assert plugin.name == claude["name"] == codex["name"] == metadata["name"]
for field in ("name", "version", "description"):
    assert metadata[field] == other[field], field
skill = plugin / "skills/pass"
assert "name: pass\n" in (skill / "SKILL.md").read_text()
assert (skill / "scripts/relay.swift").is_file()
print("PASS: one plugin directory, matching manifests, shared files")
