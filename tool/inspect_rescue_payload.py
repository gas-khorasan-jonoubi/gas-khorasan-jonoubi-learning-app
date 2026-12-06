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
# Even when the final payload is damaged, recover complete top-level pack
# objects from the valid UTF-8 prefix. Never treat a partial object as valid.
valid_utf8_end = len(decoded)
try:
    decoded_text = decoded.decode("utf-8")
except UnicodeDecodeError as exc:
    valid_utf8_end = exc.start
    decoded_text = decoded[:valid_utf8_end].decode("utf-8")
report["first_invalid_utf8_byte"] = None if valid_utf8_end == len(decoded) else valid_utf8_end

recovered_packs = []
try:
    stripped = decoded_text.lstrip()
    if not stripped.startswith("["):
        raise ValueError("Payload does not start with a JSON array")
    position = 1
    json_decoder = json.JSONDecoder()
    while position < len(stripped):
        while position < len(stripped) and stripped[position] in " \\t\\r\\n,":
            position += 1
        if position >= len(stripped) or stripped[position] == "]":
            break
        pack, next_position = json_decoder.raw_decode(stripped, position)
        if not isinstance(pack, dict):
            raise ValueError("Top-level payload item is not an object")
        recovered_packs.append(pack)
        position = next_position
except Exception as exc:
    report["recovery_stop"] = str(exc)

report["recovered_complete_pack_count"] = len(recovered_packs)
report["recovered_question_count"] = sum(
    len(pack.get("questions", [])) for pack in recovered_packs
)
if recovered_packs:
    (OUT_DIR / "partial_payload.json").write_text(
        json.dumps(recovered_packs, ensure_ascii=False, indent=2), encoding="utf-8"
    )

try:
    parsed = json.loads(decoded_text)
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
