set -eu
dpkg-query -W libarchive13
test "$(dpkg --print-architecture)" = amd64
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cd "$tmp"
echo GetPatched > message
bsdtar -cf sample.tar message
test "$(bsdtar -xOf sample.tar message)" = GetPatched
echo "Archive round trip passed"
