#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
jar="${OPENAPI_GENERATOR_JAR:?Set OPENAPI_GENERATOR_JAR to the OpenAPI Generator 7.13.0 JAR}"
jar="$(realpath "$jar")"
[[ "$(java -jar "$jar" version)" == 7.13.0 ]]
java -jar "$jar" validate -i openapi.json
locks="$(mktemp -d)"
trap 'rm -rf "$locks"' EXIT
for file in typescript/package-lock.json rust/Cargo.lock; do
  if [[ -f "clients/$file" ]]; then cp "clients/$file" "$locks/${file##*/}"; fi
done
generate() {
  local generator="$1" folder="$2" props="$3"
  rm -rf "clients/$folder"
  java -jar "$jar" generate -i openapi.json -g "$generator" -o "clients/$folder" \
    --git-host github.com --git-user-id lookatme01 --git-repo-id rbb-sdk --additional-properties="$props,hideGenerationTimestamp=true,disallowAdditionalPropertiesIfNotPresent=false,generateSourceCodeOnly=false" \
    --global-property apiTests=false,modelTests=false
  rm -rf "clients/$folder/.github" "clients/$folder/.travis.yml" "clients/$folder/git_push.sh"
}
generate typescript-fetch typescript npmName=rbb-sdk,npmVersion=0.1.0,supportsES6=true
generate python python packageName=rbb_sdk,projectName=rbb-sdk,packageVersion=0.1.0
generate go go packageName=rbbsdk,packageVersion=0.1.0,gitHost=github.com,gitUserId=lookatme01,gitRepoId=rbb-sdk/clients/go,withGoMod=true
generate rust rust packageName=rbb-sdk,packageVersion=0.1.0,library=reqwest

# Private, unpublished SDK: remove default generated Unlicense metadata, and enable HTTPS in Rust.
python3 - <<'PATCH'
import json
from pathlib import Path
p = Path("clients/rust/Cargo.toml")
s = p.read_text().replace('# Override this license by providing a License Object in the OpenAPI.\nlicense = "Unlicense"\n', '')
s = s.replace('features = ["json", "multipart"]', 'features = ["json", "multipart", "rustls-tls"]')
s = s.replace("[dependencies]", '[dev-dependencies]\ntokio = { version = "1", features = ["macros", "rt"] }\n\n[dependencies]')
p.write_text(s)
p = Path("clients/rust/.gitignore")
p.write_text(p.read_text().replace("Cargo.lock\n", ""))
p = Path("clients/go/go.mod")
lines = p.read_text().splitlines()
lines[0] = "module github.com/lookatme01/rbb-sdk/clients/go"
p.write_text("\n".join(lines) + "\n")
p = Path("clients/typescript/package.json")
s = json.loads(p.read_text())
s["private"] = True
s["license"] = "UNLICENSED"
p.write_text(json.dumps(s, indent=2) + "\n")
PATCH
# Keep integration tests outside output folders so regenerating cannot erase them.
mkdir -p clients/rust/tests
cp tests/contract.rs clients/rust/tests/contract.rs
cp tests/contract_test.go clients/go/contract_test.go

for file in typescript/package-lock.json rust/Cargo.lock; do
  if [[ -f "$locks/${file##*/}" ]]; then cp "$locks/${file##*/}" "clients/$file"; fi
done
