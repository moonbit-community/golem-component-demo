///|
pub fn discover_agent_types() -> Result[
  Array[@common.AgentType],
  @common.AgentError,
] {
  ...
}

///|
pub fn get_definition() -> @common.AgentType {
  ...
}

///|
pub async fn initialize(
  _agent_type : String,
  _input : @types.SchemaValueTree,
  _principal : @common.Principal,
  _background_group : @async-core.TaskGroup[Unit],
) -> Result[Unit, @common.AgentError] {
  ...
}

///|
pub async fn invoke(
  _method_name : String,
  _input : @types.SchemaValueTree,
  _principal : @common.Principal,
  _background_group : @async-core.TaskGroup[Unit],
) -> Result[@types.SchemaValueTree?, @common.AgentError] {
  ...
}
