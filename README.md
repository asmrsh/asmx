# asmx

<!-- readmeter:views -->
![README](https://github.com/LIghtJUNction/gh-readmeter/releases/download/portfolio-readmeters/repo-1484650018.gif)![README views (estimated)](https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Fapi.github.com%2Frepos%2FLIghtJUNction%2Fgh-readmeter%2Freleases%2Fassets%2F872169548&query=%24.download_count&label=README%20%E6%9F%A5%E7%9C%8B%E6%AC%A1%E6%95%B0%EF%BC%88%E4%BC%B0%E7%AE%97%EF%BC%89&style=flat-square&labelColor=24292f&color=087f70)
<!-- /readmeter:views -->

ASMX is retired. The active compiler, portable `.pa` language and architecture
translation pipeline have been removed from this branch.

Use [ASMR](https://github.com/asmrsh/asmr) to build and distribute source written
for each target. Maintain native assembly in `src/<target>/` or `src/<arch>/`
and WebAssembly text in `.wat` files. Each implementation can repeat the same
logic while using its target's actual instructions and ABI.

## Native targets

Write the assembly for the selected CPU and operating system, then build it
with its assembler and linker:

```sh
asmr build --target x86_64-linux
asmr build --target aarch64-linux
asmr build --target riscv64-linux
```

ASMR selects the target's source directory. It does not translate assembly from
another architecture.

## WebAssembly

Write a complete WAT module and build it with WABT:

```sh
asmr build --target wasm32-unknown-unknown
asmr build --target wasm32-wasip1
```

The output is `build/<target>/<package>.wasm`. WASIp1 commands run through
`asmr run --target wasm32-wasip1` with Wasmtime. Library exports are loaded by
the consuming host. `asmr package` distributes WAT source together with the
manifest and registry metadata.

See the [ASMR WebAssembly documentation](https://github.com/asmrsh/asmr#webassembly-text-packages)
for manifests, source layout and publishing. Previous ASMX implementations
remain in this repository's Git history under the MIT license.
