//// Team board project mirror; Rust owns validation and the board owns the identity.

import gleam/order
import gleam/string

// reason: this brand differs from BoardModelId because a project holds many models.
/// One project of the team board.
pub opaque type BoardProjectId {
  BoardProjectId(value: String)
}

/// Wrap a trusted wire string unchanged, including malformed or empty text.
/// Rust refuses blank and padded text before this seam.
pub fn from_wire(value: String) -> BoardProjectId {
  BoardProjectId(value)
}

/// Return the exact wire text without normalization.
pub fn value(id: BoardProjectId) -> String {
  id.value
}

/// Case-sensitive lexical order of the wire text, which says nothing about time.
pub fn compare(a: BoardProjectId, b: BoardProjectId) -> order.Order {
  string.compare(a.value, b.value)
}
