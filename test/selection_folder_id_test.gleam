//// Checks exact preservation and ordering of trusted folder identities, including malformed text.

import gids/selection_folder_id
import gleam/order
import gleeunit/should

pub fn folder_identity_survives_the_wire_test() {
  let value = "0B9E4F1C-6A2D-4C3E-8F70-1D2C3B4A5E6F"
  let folder = selection_folder_id.from_wire(value)
  folder |> should.equal(selection_folder_id.from_wire(value))
  folder |> should.not_equal(selection_folder_id.from_wire("roof"))
  selection_folder_id.value(folder) |> should.equal(value)
  selection_folder_id.compare(folder, selection_folder_id.from_wire(value))
  |> should.equal(order.Eq)
  let malformed = selection_folder_id.from_wire(" roof ")
  selection_folder_id.value(malformed) |> should.equal(" roof ")
  selection_folder_id.compare(malformed, folder) |> should.equal(order.Lt)
}
