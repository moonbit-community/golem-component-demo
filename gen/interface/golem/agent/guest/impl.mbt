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
pub fn initialize(
  _agent_type : String,
  _input : @common.DataValue,
) -> Result[Unit, @common.AgentError] {
  ...
}

///|
pub fn invoke(
  _method_name : String,
  _input : @common.DataValue,
) -> Result[@common.DataValue, @common.AgentError] {
  ...
}
