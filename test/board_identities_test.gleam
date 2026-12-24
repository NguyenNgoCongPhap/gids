//// Covers the capture and team board identities: exact wire text, malformed trusted text included, case-sensitive equality and lexical order.

import gids/analysis_capture_identity
import gids/board_model_id
import gids/board_project_id
import gids/board_release_id
import gids/stored_model_revision_id
import gleam/list
import gleam/order
import gleeunit/should

// reason: wire_contract differs from the source-handle contracts because these identities are free text, not GUIDs.
fn wire_contract(
  from_wire: fn(String) -> id,
  value: fn(id) -> String,
  compare: fn(id, id) -> order.Order,
) {
  list.each(
    ["analysis-model.v2.fnv1a128:00ff", "DA-01", "", " padded ", "a\r\n"],
    fn(text) { text |> from_wire |> value |> should.equal(text) },
  )
  should.be_true(from_wire("DA-01") == from_wire("DA-01"))
  should.be_false(from_wire("DA-01") == from_wire("da-01"))
  compare(from_wire("DA-01"), from_wire("DA-02")) |> should.equal(order.Lt)
  compare(from_wire("DA-01"), from_wire("DA-01")) |> should.equal(order.Eq)
  compare(from_wire("a"), from_wire("A")) |> should.equal(order.Gt)
}

pub fn analysis_capture_identity_mirrors_its_wire_text_test() {
  wire_contract(
    analysis_capture_identity.from_wire,
    analysis_capture_identity.value,
    analysis_capture_identity.compare,
  )
}

pub fn stored_model_revision_id_mirrors_its_wire_text_test() {
  wire_contract(
    stored_model_revision_id.from_wire,
    stored_model_revision_id.value,
    stored_model_revision_id.compare,
  )
}

pub fn board_project_id_mirrors_its_wire_text_test() {
  wire_contract(
    board_project_id.from_wire,
    board_project_id.value,
    board_project_id.compare,
  )
}

pub fn board_release_id_mirrors_its_wire_text_test() {
  wire_contract(
    board_release_id.from_wire,
    board_release_id.value,
    board_release_id.compare,
  )
}

pub fn board_model_id_mirrors_its_wire_text_test() {
  wire_contract(
    board_model_id.from_wire,
    board_model_id.value,
    board_model_id.compare,
  )
}
