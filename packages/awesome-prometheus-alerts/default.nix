{ stdenv
, fetchFromGitHub
, yq
, ...
}:
stdenv.mkDerivation rec {
  name = "awesome-prometheus-alerts";
  src = fetchFromGitHub {
    owner = "samber";
    repo = name;
    rev = "2026-09-07.1";
    sha256 = "sha256-IRKMODPvrfYHny1hFibqUeJ1HoXi0RqySIO/exdnMhM=";
  };

  installPhase = ''
    mkdir -p "$out"
    cp -r dist/rules/* $out
  '';

  fixupPhase = ''
    ${yq}/bin/yq -yi --argjson names '["HostMemoryIsUnderutilized","HostCpuIsUnderutilized"]' \
      'del(.groups[].rules[] | select(.alert as $a | $names | index($a)))' \
      $out/host-and-hardware/node-exporter.yml
  '';
}
