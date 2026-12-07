import os
from pathlib import Path

SOURCE_DIR = Path(r"D:\workspaces\github\wikusuma\PrompTray")
OUTPUT_FILE = SOURCE_DIR / "CAPSULATED_PROMPTTRAY_MASTER_KNOWLEDGE_MERGED.md"

# Ubah ke True jika ingin melewati folder arsip lama (N10-LOGS\1.ARCHIEVE)
EXCLUDE_ARCHIVE = False

SKIP_DIRS = {".git", "__pycache__", "node_modules"}
SKIP_FILES = {
    ".gitignore",
    "merge_prompttray.py",
    "CAPSULATED_PROMPTTRAY_MASTER_KNOWLEDGE.md",
    "CAPSULATED_PROMPTTRAY_MASTER_KNOWLEDGE_MERGED.md",
}
BINARY_EXTS = {
    ".zip", ".png", ".jpg", ".jpeg", ".gif", ".pdf",
    ".exe", ".dll", ".pyc", ".db", ".sqlite", ".bat", ".ps1",
}
LAYER_ORDER = [
    "L1-PRIMACY",
    "L2-CONTEXT",
    "L3-REASONING",
    "L4-SAFETY",
    "L5-RECENCY",
    "L8-CONTEXT_TO_GENERATE",
    "L9-INSTRUCTIONS",
    "M1-MASTER_INSTRUCTION",
    "M2-MASTER_PATCH",
    "M3_NEW_REQ_ADD_ON",
    "N10-LOGS",
]
LANG_MAP = {
    ".py": "python",
    ".json": "json",
    ".xml": "xml",
}


def collect_files(root: Path) -> list[Path]:
    files: list[Path] = []
    for dirpath, dirnames, filenames in os.walk(root):
        dirnames[:] = [
            d for d in dirnames
            if d not in SKIP_DIRS and not (EXCLUDE_ARCHIVE and d == "1.ARCHIEVE")
        ]
        for name in filenames:
            if name in SKIP_FILES:
                continue
            p = Path(dirpath) / name
            if p.suffix.lower() in BINARY_EXTS:
                continue
            files.append(p)
    return files


def sort_key(p: Path) -> tuple[int, str]:
    rel = p.relative_to(SOURCE_DIR)
    top = rel.parts[0] if rel.parts else ""
    rank = LAYER_ORDER.index(top) if top in LAYER_ORDER else 999
    return (rank, str(rel).lower())


def main() -> None:
    if not SOURCE_DIR.exists():
        raise SystemExit(f"Folder tidak ditemukan: {SOURCE_DIR}")

    files = sorted(collect_files(SOURCE_DIR), key=sort_key)
    chunks = [
        "# CAPSULATED PROMPTTRAY MASTER KNOWLEDGE (MERGED)\n\n",
        f"> Auto-merged from `{SOURCE_DIR}`\n",
        f"> Total files: {len(files)}\n\n---\n\n",
    ]

    for p in files:
        rel = p.relative_to(SOURCE_DIR)
        ext = p.suffix.lower()
        content = p.read_text(encoding="utf-8", errors="replace").strip()

        chunks.append(f"<!-- START: {rel} -->\n")
        chunks.append(f"## File: `{rel}`\n\n")
        if ext == ".md":
            chunks.append(f"{content}\n")
        else:
            lang = LANG_MAP.get(ext, "text")
            chunks.append(f"```{lang}\n{content}\n```\n")
        chunks.append(f"\n<!-- END: {rel} -->\n\n---\n\n")

    final_text = "".join(chunks)
    OUTPUT_FILE.write_text(final_text, encoding="utf-8")
    size_kb = OUTPUT_FILE.stat().st_size / 1024
    print(f"Selesai! {len(files)} file digabung -> {OUTPUT_FILE} ({size_kb:.1f} KB)")


if __name__ == "__main__":
    main()
