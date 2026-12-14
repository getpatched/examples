set -eu
dpkg-query -W libarchive13
test "$(dpkg --print-architecture)" = amd64
tar -cf /tmp/sample.tar smoke.sh
python3 - <<'PY'
from ctypes import CDLL, c_void_p, byref, create_string_buffer
lib = CDLL("libarchive.so.13")
lib.archive_read_new.restype = c_void_p
reader = c_void_p(lib.archive_read_new())
assert reader
assert lib.archive_read_support_format_tar(reader) == 0
assert lib.archive_read_open_filename(reader, b"/tmp/sample.tar", 10240) == 0
entry = c_void_p()
assert lib.archive_read_next_header(reader, byref(entry)) == 0
buf = create_string_buffer(8192)
size = lib.archive_read_data(reader, buf, len(buf))
assert size > 0 and buf.raw[:size] == open("smoke.sh", "rb").read()
assert lib.archive_read_free(reader) == 0
print("Archive round trip passed")
PY
