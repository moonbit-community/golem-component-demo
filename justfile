build target=("debug"):
    @echo 'Building targeting {{ target }}'
    moon build --target wasm --{{ target }}
    wasm-tools component embed --encoding utf16 wit _build/wasm/{{ target }}/build/gen/gen.wasm -o _build/agent.core.wasm
    wasm-tools component new _build/agent.core.wasm -o _build/agent.wasm
    wasm-tools validate _build/agent.wasm

# wit-bindgen 0.64.1
generate:
    wit-bindgen moonbit --project-name moonbit-community/golem_demo --ignore-module-file --derive-debug --derive-eq --derive-error wit
    moon fmt
    moon check --target wasm

clean:
    @echo 'Cleaning project'
    moon clean
