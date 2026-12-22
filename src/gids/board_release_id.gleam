//// Team board release mirror; Rust owns validation and the board owns the identity.

import gleam/order
import gleam/string

// reason: this brand differs from BoardModelId because a release holds a revision of a model and passes, while the model stays.
/// One release of a team board project, which holds a revision of a model.
pub opaque type BoardReleaseId {
  BoardReleaseId(value: String)
}

/// Wrap a trusted wire string unchanged, including malformed or empty text.
/// Rust refuses blank and padded text before this seam.
pub fn from_wire(value: String) -> BoardReleaseId {
  BoardReleaseId(value)
}

/// Return the exact wire text without normalization.
pub fn value(id: BoardReleaseId) -> String {
  id.value
}

/// Case-sensitive lexical order of the wire text, which says nothing about time.
pub fn compare(a: BoardReleaseId, b: BoardReleaseId) -> order.Order {
  string.compare(a.value, b.value)
}
