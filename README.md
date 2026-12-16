# Golem WIT bindings demo

For building agents, use the [official Golem MoonBit SDK](https://github.com/golemcloud/moonbit-sdk).

This workspace demonstrates the low-level component boundary defined by
[`wit/world.wit`](wit/world.wit) for Golem 1.6.4. The guest exports are
placeholders, not a working agent.

The [standalone example](example/main.mbt) uses the generated `SchemaValueTree`
type to encode and read a method argument without a Golem host. From the workspace root:

```sh
moon run --target wasm example  # Hello, MoonBit!
moon test --target wasm example
```

`just test` also packages the component, checks it against the WIT world with
`wasm-tools`, and compiles it with Wasmtime. `just generate` regenerates the
bindings from vendored WIT using `wit-bindgen` 0.64.1.
