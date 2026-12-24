//// Content identity of one analysis capture mirror; Rust owns validation and the board owns the identity.

import gleam/order
import gleam/string

// reason: this brand differs from SourceCaptureId because it follows the capture's content, not one displayed session.
/// It names a capture's record and forces together, never a model revision.
pub opaque type AnalysisCaptureIdentity {
  AnalysisCaptureIdentity(value: String)
}

/// Wrap a trusted wire string unchanged, including malformed or empty text.
/// Rust refuses blank and padded text before this seam.
pub fn from_wire(value: String) -> AnalysisCaptureIdentity {
  AnalysisCaptureIdentity(value)
}

/// Return the exact wire text without normalization.
pub fn value(id: AnalysisCaptureIdentity) -> String {
  id.value
}

/// Case-sensitive lexical order of the wire text, which says nothing about time.
pub fn compare(
  a: AnalysisCaptureIdentity,
  b: AnalysisCaptureIdentity,
) -> order.Order {
  string.compare(a.value, b.value)
}
