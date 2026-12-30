# gids

**Owns:** Opaque brands for structural entity identifiers crossing typed wire
DTOs into Gleam, with one module per brand. IDs are wire-trusted; the Rust
boundary validates them.

**Refuses:** Physical quantities (`gunit` owns those), validation or parsing
policy, and app-local ID types. Add missing ID brands here.

Browse the available brands in [the generated catalog](docs/CATALOG.md).

## IFC identity mirrors

The input strings have already been validated at the wire boundary.
The outputs are distinct IfcGlobalId and ModelContentSha256 brands
with exact round-trip, case-sensitive equality and lexical compare. The upstream
IfcMemberIdentity combines both leaves; ExpressId is not persistent identity.

Rust owns validation and lowercase digest normalization; these mirrors preserve
even malformed text supplied to their trusted seam. They never hash, mint IDs,
look up a model, or add parsing policy. Rewrapping is total, with no local failure.

## Source-choice and capture handle mirrors

The input strings are trusted GUIDs validated by Rust. The outputs are distinct `SourceTargetId`
and `SourceCaptureId` types in `gids/source_target_id` and
`gids/source_capture_id`, using the existing `from_wire`, `value` and `compare`
operations and structural equality. Equal underlying text never makes the two
nominal types interchangeable.

These nonsecret opaque lookup handles identify a source choice and the exact
displayed IFC or analysis-controller capture, respectively. The capture handle
binds preparation and execution to that displayed capture, rather than merely
the same process or member keys; the owning Rust workflow enforces that binding.
Neither handle is a process ID, credential, liveness proof or native IDEA
identity. Gids never parses, mints, normalizes or refreshes them. Rewrapping
trusted text is total, including malformed or empty text; invalid GUID input is
refused by the Rust boundary before the trusted wire seam.

## Team board and analysis capture identity mirrors

Inputs are trusted wire strings Rust has checked to be nonempty and unpadded. The
outputs are the distinct types `AnalysisCaptureIdentity`, `StoredModelRevisionId`,
`BoardProjectId`, `BoardReleaseId` and `BoardModelId`, one module each, with
`from_wire`, `value` and `compare`. A capture's content, a stored model's revision
and a board model never stand for one another, even with equal text.

Rewrapping preserves even malformed text. The wrappers perform no parsing,
identifier generation or lookup.
