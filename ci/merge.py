"""Puts the compiled classes into the datapack jar: one mod jar (python3 ci/merge.py data.jar code.jar out.jar)."""
import sys, zipfile

data, code, out = sys.argv[1:4]
with zipfile.ZipFile(out, "w", zipfile.ZIP_DEFLATED) as z, zipfile.ZipFile(data) as d, zipfile.ZipFile(code) as c:
    have = set(d.namelist())
    seen = set()
    for n in c.namelist():
        # metadata comes from the datapack jar (one source of truth), everything else from the code jar
        if n.endswith("/") or (n in ("META-INF/mods.toml", "pack.mcmeta") and n in have):
            continue
        z.writestr(n, c.read(n))
        seen.add(n)
    for n in d.namelist():
        if n.endswith("/") or n in seen:
            continue
        b = d.read(n)
        if n == "META-INF/mods.toml":
            b = b.replace(b'modLoader="lowcodefml"', b'modLoader="javafml"')
        z.writestr(n, b)
