///|
// A method with one string argument receives a record of node indices.
fn arguments(name : String) -> @types.SchemaValueTree {
  { value_nodes: [StringValue(name), RecordValue([0])], root: 1, }
}

///|
fn read_name(input : @types.SchemaValueTree) -> String? {
  guard input.value_nodes.get(input.root) is Some(RecordValue([index])) else {
    return None
  }
  match input.value_nodes.get(index) {
    Some(StringValue(name)) => Some(name)
    _ => None
  }
}

///|
fn main {
  guard read_name(arguments("MoonBit")) is Some(name) else {
    abort("invalid arguments")
  }
  println("Hello, \{name}!")
}
