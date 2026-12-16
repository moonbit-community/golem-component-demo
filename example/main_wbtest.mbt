///|
test "round-trip the string argument through its record" {
  assert_true(read_name(arguments("MoonBit")) is Some("MoonBit"))
}

///|
test "reject a dangling field index" {
  assert_true(read_name({ value_nodes: [RecordValue([1])], root: 0, }) is None)
}
