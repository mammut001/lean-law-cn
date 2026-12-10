import zipfile, sys, os
src, dst = sys.argv[1], sys.argv[2]
z = zipfile.ZipFile(src)
n = 0
for info in z.infolist():
    name = info.filename
    if not (info.flag_bits & 0x800):
        try:
            name = name.encode('cp437').decode('utf-8')
        except Exception:
            pass
    if name.endswith('/'):
        continue
    out = os.path.normpath(os.path.join(dst, name))
    assert out.startswith(os.path.abspath(dst))
    os.makedirs(os.path.dirname(out), exist_ok=True)
    with open(out, 'wb') as f:
        f.write(z.read(info))
    n += 1
print(n, "files")
