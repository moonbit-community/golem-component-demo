golem := "1.6.4"
sha256 := "ee1d8a9f7054750285f30a66065f897fa5210913f8880175cd85938b6d5d3653"
archive := "_build/golem-" + golem + ".tar.gz"

build target=("debug"):
    @echo 'Building targeting {{ target }}'
    moon build --target wasm --{{ target }}
    wasm-tools component embed --encoding utf16 wit _build/wasm/{{ target }}/build/moonbit-community/golem_demo/gen/gen.wasm -o _build/agent.core.wasm
    wasm-tools component new _build/agent.core.wasm -o _build/agent.wasm
    wasm-tools validate --features cm-async _build/agent.wasm
    wasm-tools component targets -w agent wit _build/agent.wasm

# Golem is a local wkg override: its archive checksum, not wkg.lock, pins the release.
fetch:
    mkdir -p _build
    curl --fail --location --silent --show-error https://codeload.github.com/golemcloud/golem/tar.gz/refs/tags/v{{golem}} -o {{archive}}
    echo "{{sha256}}  {{archive}}" | shasum -a 256 -c -
    tar -xzf {{archive}} -C _build golem-{{golem}}/wit
    wasm-tools component wit _build/golem-{{golem}}/wit -o _build/golem.wit
    wkg fetch -t wit

# Bump golem and sha256 above, then refresh the local override and bindings.
update: fetch generate

# wit-bindgen 0.64.1
generate:
    wit-bindgen moonbit --project-name moonbit-community/golem_demo --ignore-module-file --derive-debug --derive-eq --derive-error wit
    moon fmt
    moon check --target wasm

test: build
    moon test --target wasm
    wasmtime compile -W component-model-async=y _build/agent.wasm -o _build/agent.cwasm

clean:
    @echo 'Cleaning project'
    moon clean
