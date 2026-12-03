<!-- SPDX-License-Identifier: MIT OR Apache-2.0 -->
# EuryOS SDK bundle 0.2.0

This is the second checked-in native package build bundle for EuryOS. It is a
versioned build input, not a checkout of EuryOS core code.

The bundle contains:

- the `eury-sdk` crate revision selected by the consuming package;
- the pinned nightly toolchain and required `rust-src` component;
- the AArch64 package target template and its linker layout;
- the exact `-Zbuild-std` settings needed by the current target; and
- this wrapper, which resolves the linker script to an absolute path before
  invoking Cargo.

The package manifest schema, signing/index tooling, and QEMU development image
are separate system-distribution inputs. They are not silently implied by a
crate published on crates.io.

## Build an external package

Copy or install this bundle into the package repository, pin the matching
`eury-sdk` revision in that repository's `Cargo.toml`, and run:

```sh
sh sdk/eury-sdk-bundle/0.2.0/build.sh service
```

The project must contain a `Cargo.lock`. The resulting binary is under the
project's normal Cargo target directory at:

```text
target/aarch64-euryos-driver/release/<binary>
```

The current target is the lightweight native package layout: a fixed
`0x4000_0000` image base and a 64 KiB main stack that the loader maps below a guard
page (declared with `-z stack-size`, written as `PT_GNU_STACK`; not part of `.bss`).
This level differs from 0.1.0 in exactly that: `eury-sdk`'s `entry!` no longer sets
`sp`, so it only links against a bundle at this level or later (its linker script defines
`__eury_stack_sized`). A future SDK level
can add another target without changing this bundle's contents.
