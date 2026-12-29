# sightline

[![License: GPL-3.0](https://img.shields.io/badge/License-GPL--3.0-red.svg)](LICENSE)

Standalone local multi-language code knowledge graph CLI and stdio MCP server written in **H**, backed by SQLite WAL + FTS5 via `hl_sqlite`.

## Features

- **Scope & Noise Exclusion (`sightline census`)**: Scans one or more repository roots, automatically skipping build directories (`build/`, `dist/`, `.git/`, `zig-cache/`, `zig-out/`, `node_modules/`), generated C compiler snapshots (`bootstrap/hlc_seed*.c`), binaries/assets, and test fixtures (`--include-tests` opt-in), writing clean relative-path configuration to `sightline.json`.
- **Incremental Multi-Language Indexing (`sightline sync`)**: Uses mtime + SHA-256 change detection to index **H** (`.hln`), **C/C++** (`.c`, `.h`, `.cpp`, `.hpp`), and **Zig** (`.zig`) source files into `.sightline/graph.db`, extracting structural nodes, attributes, imports, call sites (with comment/string stripping), type references, and cross-repo edges.
- **High-Signal Queries (`explore`, `impact`, `search`, `callers`, `callees`, `repos`, `stats`)**: BM25-ranked FTS5 symbol search, line-numbered definition snippets, direct callers/callees, and 1..N-hop transitive blast-radius BFS across repositories in concise text or strict `--json`.
- **Visual Graphs (`sightline graph`)**: Renders layered symbol neighborhood or module dependency graphs directly to PNG, SVG, interactive HTML, Graphviz DOT, or Mermaid, routing outputs by default into `<Pictures>/sightline/`.
- **Built-in Stdio MCP Server (`sightline mcp`)**: JSON-RPC 2.0 MCP server exposing `sightline_explore`, `sightline_search`, `sightline_callers`, `sightline_impact`, `sightline_repos`, and `sightline_graph`.

## Build and Test

```sh
hlc test tests/
hlc build -O2 -o build/sightline
```

## Usage

```sh
# Generate sightline.json across one or more repositories
sightline census . ../other-repo --out sightline.json

# Incrementally sync into .sightline/graph.db
sightline sync

# Explore a symbol with snippets, callers, callees, and 2-hop blast radius
sightline explore open_pool --hops 2 --snippets

# Compute transitive blast radius before changing shared symbols
sightline impact SqliteDb --hops 4

# Fast lookups and JSON scripting
sightline search parse_header --json
sightline callers ensure_sqlite_api --json
sightline callees open_pool --json
sightline repos
sightline stats

# Generate visual PNG/SVG/HTML graphs (saved under ~/Pictures/sightline/ by default)
sightline graph SqliteDb --hops 2
sightline graph --repo myrepo --format svg

# Start the stdio MCP server
sightline mcp --db .sightline/graph.db
```

## License

Licensed under the **GNU General Public License v3.0 (GPL-3.0)** (`GPL-3.0-only`). Copyright (c) 2026 **buntatoes**. See [LICENSE](LICENSE).
