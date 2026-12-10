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
    root = os.path.abspath(dst)
    out = os.path.abspath(os.path.join(root, name))
    assert out.startswith(root + os.sep), f"压缩包里的路径跑出了目标目录：{name}"
    os.makedirs(os.path.dirname(out), exist_ok=True)
    with open(out, 'wb') as f:
        f.write(z.read(info))
    n += 1
print(n, "files")
