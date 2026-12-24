//// Revision of a model the team board stores mirror; Rust owns validation and the board owns the identity.

import gleam/order
import gleam/string

// reason: this brand differs from AnalysisCaptureIdentity because the sender mints it for one stored model and no forces give it.
/// A replaced model has another one, whatever its content.
pub opaque type StoredModelRevisionId {
  StoredModelRevisionId(value: String)
}

/// Wrap a trusted wire string unchanged, including malformed or empty text.
/// Rust refuses blank and padded text before this seam.
pub fn from_wire(value: String) -> StoredModelRevisionId {
  StoredModelRevisionId(value)
}

/// Return the exact wire text without normalization.
pub fn value(id: StoredModelRevisionId) -> String {
  id.value
}

/// Case-sensitive lexical order of the wire text, which says nothing about time.
pub fn compare(
  a: StoredModelRevisionId,
  b: StoredModelRevisionId,
) -> order.Order {
  string.compare(a.value, b.value)
}
