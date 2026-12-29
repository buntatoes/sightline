# Changelog

All notable changes to `sightline` are documented in this file.

## [Unreleased]

### Changed
- Licensed `sightline` under the **GNU General Public License v3.0 (GPL-3.0)** (`GPL-3.0-only`; see [LICENSE](LICENSE)).

## [0.1.0] - 2026-12-21

### Added
- `sightline census` with noise/build/generated-seed/binary/test exclusion and relative-path `sightline.json` generation.
- `sightline sync` (`index`) incremental mtime + SHA-256 indexing into SQLite WAL + FTS5 via `hl_sqlite`.
- Multi-language structural extractors for H (`.hln`), C/C++ (`.c`, `.h`, `.cpp`, `.cc`, `.cxx`, `.hpp`, `.hh`, `.hxx`), and Zig (`.zig`) with string/comment stripping and cross-repo edge resolution.
- Optional `--hlc-symbols` enrichment via `hlc --mcp` `hl_inspect_symbols`.
- `explore`, `impact`, `search`, `callers`, `callees`, `repos`, and `stats` queries with text and `--json` outputs.
- Visual dependency graphs (`sightline graph` and MCP `sightline_graph`) supporting `png` (built-in pure-H software rasterizer + DEFLATE/CRC32 encoder), `svg`, interactive `html`, `dot`, and `mermaid`, automatically routed to `<Pictures>/sightline/` (`$XDG_PICTURES_DIR` / `user-dirs.dirs` / `$HOME/Pictures`).
- Built-in JSON-RPC 2.0 stdio MCP server (`sightline mcp`) exposing `sightline_explore`, `sightline_search`, `sightline_callers`, `sightline_impact`, `sightline_repos`, and `sightline_graph`.
