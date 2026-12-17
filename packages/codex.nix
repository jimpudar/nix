{ fetchurl, installShellFiles, runCommand }:

let
  version = "0.178.0";
  src = fetchurl {
    url = "https://github.com/openai/codex/releases/download/rust-v${version}/codex-package-aarch64-apple-darwin.tar.gz";
    hash = "sha256-oDlSBiTukFEXPBHYjEajYj2IIOFzFRdlhlc7LTtlH4o=";
  };
in
runCommand "codex-${version}" {
  inherit version;
  nativeBuildInputs = [ installShellFiles ];
  meta.platforms = [ "aarch64-darwin" ];
  meta.mainProgram = "codex";
} ''
  # Keep the signed binaries and their runtime resources together.
  mkdir -p "$out/libexec/codex" "$out/bin"
  tar -xzf ${src} -C "$out/libexec/codex"
  ln -s ../libexec/codex/bin/codex "$out/bin/codex"
  installShellCompletion --cmd codex --zsh <("$out/bin/codex" completion zsh)
''
