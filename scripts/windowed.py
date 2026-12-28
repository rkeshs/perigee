"""Turns a Windows console program into one with only a window, by its header's subsystem field."""
import struct, sys
path = sys.argv[1]
data = bytearray(open(path, "rb").read())
pe = struct.unpack_from("<I", data, 0x3C)[0]
if data[pe : pe + 4] != b"PE\0\0":
    sys.exit(f"{path} isn't a Windows program")
at = pe + 24 + 68
print("subsystem was", struct.unpack_from("<H", data, at)[0])
struct.pack_into("<H", data, at, 2)
open(path, "wb").write(data)
