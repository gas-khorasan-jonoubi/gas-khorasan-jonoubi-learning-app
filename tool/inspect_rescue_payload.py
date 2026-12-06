#!/usr/bin/env python3
"""Diagnostic-only extractor for the compressed rescue exam payload.

It never edits production sources. On corruption it preserves the decompressed
prefix and records the exact compressed-byte offset for recovery.
"""
from __future__ import annotations

import base64
import json
import re
import sys
import zlib
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DATA_DIR = ROOT / "lib" / "data"
OUT_DIR = ROOT / "build" / "rescue-payload-review"
OUT_DIR.mkdir(parents=True, exist_ok=True)

parts = []
for path in sorted(DATA_DIR.glob("rescue_exam_data_part_*.dart")):
    match = re.search(r"=\s*'([A-Za-z0-9+/=]+)'\s*;", path.read_text(encoding="utf-8"))
    if not match:
        raise SystemExit(f"Could not parse Base64 payload in {path.name}")
    parts.append((path.name, match.group(1)))

encoded = "".join(value for _, value in parts)
compressed = base64.b64decode(encoded, validate=True)
decoder = zlib.decompressobj()
decoded = bytearray()
failure = None

# Byte-at-a-time processing preserves every valid output byte before the
# first malformed DEFLATE byte, rather than losing a whole failing chunk.
for offset, value in enumerate(compressed):
    try:
        decoded.extend(decoder.decompress(bytes((value,))))
    except zlib.error as exc:
        failure = {"compressed_byte_offset": offset, "error": str(exc)}
        break

prefix_path = OUT_DIR / "partial_payload.bin"
prefix_path.write_bytes(decoded)
report = {
    "part_files": [name for name, _ in parts],
    "base64_characters": len(encoded),
    "compressed_bytes": len(compressed),
    "decoded_prefix_bytes": len(decoded),
    "failure": failure,
    "stream_eof": decoder.eof,
}
try:
    parsed = json.loads(decoded.decode("utf-8"))
    report["json_valid"] = True
    report["pack_count"] = len(parsed)
    report["question_count"] = sum(len(pack.get("questions", [])) for pack in parsed)
    (OUT_DIR / "partial_payload.json").write_text(
        json.dumps(parsed, ensure_ascii=False, indent=2), encoding="utf-8"
    )
except Exception as exc:
    report["json_valid"] = False
    report["json_parse_error"] = str(exc)

(OUT_DIR / "report.json").write_text(
    json.dumps(report, ensure_ascii=False, indent=2), encoding="utf-8"
)
print(json.dumps(report, ensure_ascii=False, indent=2))
# Corruption is the diagnostic result, not a script failure.
sys.exit(0)
