{
  description = "gnosis - focused dev shell for Rust POCs (Android/native)";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs = { self, nixpkgs }:
  let
    system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};
  in
  {
    devShells.${system}.rust-pocs = pkgs.mkShell {
      name = "gnosis-rust-pocs-shell";

      buildInputs = with pkgs; [
        # Rust toolchain
        rustc
        cargo
        cargo-ndk
        rust-analyzer
        rustfmt
        rustup

        # Useful cargo helpers
        cargo-make
        cargo-watch

        # Native build toolchain
        cmake
        ninja
        clang
        gcc
        gnumake
        pkg-config

        # cbindgen (generate C headers from Rust)
        rust-cbindgen

        # Debug / profiling tools
        lldb
        gdb
        strace
        perf
        htop
        valgrind

        # Utilities
        ripgrep
        fd
        coreutils
        docker  # for APK/container experiments
      ];

      shellHook = ''
        # small env var to identify shell
        NIX_DEV="gnosis-rust-pocs"
        echo "== gnosis dev shell (rust-pocs) =="
        echo "NIX_DEV=$NIX_DEV"
        echo ""

        # Prefer zsh if available (mirror your style)
        if [ -f ~/.zshrc ]; then
          echo "Switching to zsh (Ctrl-D to exit)"
          exec zsh
        fi

        # Create a consistent models and build artifact dir
        export GNOSIS_POC_DIR="$PWD/pocs"
        export GNOSIS_MODELS_DIR="$HOME/.gnosis_models"
        mkdir -p "$GNOSIS_POC_DIR" "$GNOSIS_MODELS_DIR"

        # Ensure cargo-ndk is available (install locally if missing)
        if ! command -v cargo-ndk >/dev/null 2>&1; then
          echo "cargo-ndk not found in PATH — installing via cargo (user install)..."
          # install to ~/.cargo/bin if network available
          export CARGO_HOME="$HOME/.cargo"
          mkdir -p "$CARGO_HOME"
          if cargo install --locked cargo-ndk; then
            echo "cargo-ndk installed to $CARGO_HOME/bin"
          else
            echo "Warning: cargo-ndk install failed. If offline, pre-install cargo-ndk or add to NIX package set."
          fi
        fi

        # Quick tips for running POCs
        echo ""
        echo "Quick POC commands:"
        echo "  - Build Rust tests:   (cd pocs/rust-ffi && cargo test)"
        echo "  - Build desktop demo: (cd pocs/rust-inference && cargo build --release && ./target/release/gnosis_infer)"
        echo "  - Build Android lib:  (cd pocs/rust-ffi && cargo ndk -t arm64-v8a -o ../android-app/app/src/main/jniLibs build --release)"
        echo ""
        echo "Android tips:"
        echo "  - sdkmanager: $(command -v sdkmanager 2>/dev/null || echo '(not in PATH)')"
        echo "  - adb: $(command -v adb 2>/dev/null || echo '(not in PATH)')"
        echo ""
        echo "Profiling tips:"
        echo "  - Use 'adb shell dumpsys meminfo <package>' for mem info on device"
        echo "  - Use 'perf' or 'valgrind' for Linux desktop profiling (requires privileges)"
        echo ""

        # show rust & cargo versions for convenience
        rustc --version || true
        cargo --version || true
      '';
    };
  };
}
