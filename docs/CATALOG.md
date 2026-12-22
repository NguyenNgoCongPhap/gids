<!-- GENERATED — do not hand-edit; run scripts/gen_catalog.py -->

# gids catalog

| Module | Brand type | Primitive | Exported operations | Type doc |
| --- | --- | --- | --- | --- |
| `gids/analysis_capture_identity` | `AnalysisCaptureIdentity` | `String` | `from_wire`, `value`, `compare` | It names a capture's record and forces together, never a model revision. |
| `gids/annotation_id` | `AnnotationId` | `String` | `from_wire`, `value`, `compare` | - |
| `gids/batch_operation_id` | `BatchOperationId` | `String` | `from_wire`, `value`, `compare` | - |
| `gids/bim_addition_name` | `BimAdditionName` | `String` | `from_wire`, `value`, `compare` | - |
| `gids/board_model_id` | `BoardModelId` | `String` | `from_wire`, `value`, `compare` | One model of a team board project, the same over all its releases. |
| `gids/board_project_id` | `BoardProjectId` | `String` | `from_wire`, `value`, `compare` | One project of the team board. |
| `gids/board_release_id` | `BoardReleaseId` | `String` | `from_wire`, `value`, `compare` | One release of a team board project, which holds a revision of a model. |
| `gids/combo_name` | `ComboName` | `String` | `from_wire`, `value`, `compare` | - |
| `gids/data_key` | `DataKey` | `Int` | `from_wire`, `value`, `compare` | - |
| `gids/definition_id` | `DefinitionId` | `String` | `from_wire`, `value`, `compare` | - |
| `gids/detail_instance_id` | `DetailInstanceId` | `String` | `from_wire`, `value`, `compare` | - |
| `gids/entity_id` | `EntityId` | `String` | `from_wire`, `value`, `compare` | - |
| `gids/etabs_object_name` | `EtabsObjectName` | `String` | `from_wire`, `value`, `compare` | - |
| `gids/frame_guid` | `FrameGuid` | `String` | `from_wire`, `value`, `compare` | GUID of a host frame object, stable across renames where `FrameName` is |
| `gids/frame_id` | `FrameId` | `String` | `from_wire`, `value`, `compare` | - |
| `gids/frame_name` | `FrameName` | `String` | `from_wire`, `value`, `compare` | - |
| `gids/grid_line_name` | `GridLineName` | `String` | `from_wire`, `value`, `compare` | - |
| `gids/group_name` | `GroupName` | `String` | `from_wire`, `value`, `compare` | - |
| `gids/host_entity_id` | `HostEntityId` | `String` | `from_wire`, `value`, `compare` | - |
| `gids/ifc_global_id` | `IfcGlobalId` | `String` | `from_wire`, `value`, `compare` | Case-sensitive compressed IFC GlobalId, bound to model content by the upstream record. |
| `gids/joint_family_id` | `JointFamilyId` | `String` | `from_wire`, `value`, `compare` | - |
| `gids/joint_guid` | `JointGuid` | `String` | `from_wire`, `value`, `compare` | GUID of a host point object, stable across renames where `JointName` is |
| `gids/joint_name` | `JointName` | `String` | `from_wire`, `value`, `compare` | - |
| `gids/link_guid` | `LinkGuid` | `String` | `from_wire`, `value`, `compare` | GUID of a host link object, stable across renames where `LinkName` is |
| `gids/link_name` | `LinkName` | `String` | `from_wire`, `value`, `compare` | Name of a host link object; brand-distinct from `FrameName` and `JointName`. |
| `gids/load_case_id` | `LoadCaseId` | `Int` | `from_wire`, `value`, `compare` | - |
| `gids/load_case_name` | `LoadCaseName` | `String` | `from_wire`, `value`, `compare` | - |
| `gids/material_id` | `MaterialId` | `String` | `from_wire`, `value`, `compare` | - |
| `gids/member_id` | `MemberId` | `Int` | `from_wire`, `value`, `compare` | - |
| `gids/member_part_id` | `MemberPartId` | `Int` | `from_wire`, `value`, `compare` | - |
| `gids/mode_index` | `ModeIndex` | `Int` | `from_wire`, `value`, `compare` | - |
| `gids/model_content_sha256` | `ModelContentSha256` | `String` | `from_wire`, `value`, `compare` | Model-content SHA-256 supplied as validated lowercase text by Rust. |
| `gids/node_id` | `NodeId` | `Int` | `from_wire`, `value`, `compare` | - |
| `gids/operation_id` | `OperationId` | `Int` | `from_wire`, `value`, `compare` | - |
| `gids/parameter_name` | `ParameterName` | `String` | `from_wire`, `value`, `compare` | - |
| `gids/part_instance_id` | `PartInstanceId` | `String` | `from_wire`, `value`, `compare` | - |
| `gids/port_name` | `PortName` | `String` | `from_wire`, `value`, `compare` | - |
| `gids/process_id` | `ProcessId` | `Int` | `from_wire`, `value`, `compare` | Operating-system process id of a running host. It names a process only |
| `gids/project_connection_id` | `ProjectConnectionId` | `Int` | `from_wire`, `value`, `compare` | One connection of an open connection-design project, host-numbered. |
| `gids/render_profile_id` | `RenderProfileId` | `String` | `from_wire`, `value`, `compare` | - |
| `gids/sap_object_name` | `SapObjectName` | `String` | `from_wire`, `value`, `compare` | - |
| `gids/saved_run_id` | `SavedRunId` | `String` | `from_wire`, `value`, `compare` | Identity of one saved analysis-results run, a GUID minted by its caller. |
| `gids/section_id` | `SectionId` | `String` | `from_wire`, `value`, `compare` | - |
| `gids/selection_folder_id` | `SelectionFolderId` | `String` | `from_wire`, `value`, `compare` | A model-scoped folder for saved selections, distinct from a card ID. |
| `gids/selection_record_id` | `SelectionRecordId` | `String` | `from_wire`, `value`, `compare` | One captured selection in the selection history, recent or saved. |
| `gids/snapshot_revision_id` | `SnapshotRevisionId` | `String` | `from_wire`, `value`, `compare` | - |
| `gids/source_capture_id` | `SourceCaptureId` | `String` | `from_wire`, `value`, `compare` | Nonsecret opaque lookup handle naming the exact displayed IFC or analysis capture. |
| `gids/source_target_id` | `SourceTargetId` | `String` | `from_wire`, `value`, `compare` | Nonsecret opaque lookup handle naming a source choice. |
| `gids/stored_model_revision_id` | `StoredModelRevisionId` | `String` | `from_wire`, `value`, `compare` | A replaced model has another one, whatever its content. |
| `gids/story_name` | `StoryName` | `String` | `from_wire`, `value`, `compare` | - |
| `gids/template_name` | `TemplateName` | `String` | `from_wire`, `value`, `compare` | - |
| `gids/view_name` | `ViewName` | `String` | `from_wire`, `value`, `compare` | - |
| `gids/view_option_preset_id` | `ViewOptionPresetId` | `String` | `from_wire`, `value`, `compare` | - |
| `gids/weld_spec_id` | `WeldSpecId` | `String` | `from_wire`, `value`, `compare` | - |
