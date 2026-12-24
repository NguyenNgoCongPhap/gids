//// Team board model mirror; Rust owns validation and the board owns the identity.

import gleam/order
import gleam/string

// reason: this brand differs from BoardReleaseId because a model is the same over all its releases.
/// One model of a team board project, the same over all its releases.
pub opaque type BoardModelId {
  BoardModelId(value: String)
}

/// Wrap a trusted wire string unchanged, including malformed or empty text.
/// Rust refuses blank and padded text before this seam.
pub fn from_wire(value: String) -> BoardModelId {
  BoardModelId(value)
}

/// Return the exact wire text without normalization.
pub fn value(id: BoardModelId) -> String {
  id.value
}

/// Case-sensitive lexical order of the wire text, which says nothing about time.
pub fn compare(a: BoardModelId, b: BoardModelId) -> order.Order {
  string.compare(a.value, b.value)
}
