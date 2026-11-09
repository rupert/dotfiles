#!/bin/sh
set -eu

version="0.63.2"
target="aarch64-unknown-linux-musl"
sha256="d7aa6071b29051b9ce233c2549bf9507defc7055f3860ce6fc2272b2d180bd2d"
url="https://github.com/moonrepo/proto/releases/download/v${version}/proto_cli-${target}.tar.xz"

tmp=$(mktemp --directory /tmp/proto.XXXXXX)
trap 'rm -rf "$tmp"' EXIT

archive="$tmp/proto.tar.xz"

curl --fail --silent --show-error --location --output "$archive" "$url"

echo "${sha256}  ${archive}" | sha256sum -c

tar --extract --xz --strip-components 1 --file "$archive" --directory "$tmp"

find "$tmp"

for bin in proto proto-shim; do
  install --mode 0755 "$tmp/$bin" "/usr/local/bin/$bin"
done
