import gleam/order
import gleam/string

/// A model-scoped folder for saved selections, distinct from a card ID.
pub opaque type SelectionFolderId {
  SelectionFolderId(value: String)
}

/// Preserves the identity supplied by the validating Rust boundary.
pub fn from_wire(value: String) -> SelectionFolderId {
  SelectionFolderId(value)
}

pub fn value(id: SelectionFolderId) -> String {
  id.value
}

pub fn compare(a: SelectionFolderId, b: SelectionFolderId) -> order.Order {
  string.compare(a.value, b.value)
}
