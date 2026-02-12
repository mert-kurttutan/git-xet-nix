{
  lib,
  stdenv,
  fetchurl,
  unzip,
}:

let
  version = "0.2.0";
  src = fetchurl {
    url = "https://github.com/huggingface/xet-core/releases/download/git-xet-v${version}/git-xet-linux-x86_64.zip";
    sha256 = "sha256-gPHYIux73/llKreEPNo0bR51K4fyUQnk4EAC6gi4Gw0=";
  };

in
stdenv.mkDerivation {
  pname = "git-xet";
  inherit version src;

  dontUnpack = true;

  nativeBuildInputs = [
    unzip
  ];

  buildPhase = ''
    runHook preBuild
    mkdir -p build
    unzip -q $src -d build
    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall
    mkdir -p $out/bin
    git_xet_bin=$(find build -type f -name 'git-xet*' | head -n 1)
    if [ -z "$git_xet_bin" ]; then
      git_xet_bin=$(find build -type f -name 'xet*' | head -n 1)
    fi
    if [ -z "$git_xet_bin" ]; then
      echo "git-xet binary not found in extracted archive" >&2
      exit 1
    fi
    install -Dm755 "$git_xet_bin" "$out/bin/git-xet"

    runHook postInstall
  '';

  meta = with lib; {
    description = "git-xet (prebuilt binary)";
    homepage = "https://github.com/huggingface/xet-core";
    license = licenses.asl20;
    platforms = [ "x86_64-linux" ];
    mainProgram = "git-xet";
  };
}
