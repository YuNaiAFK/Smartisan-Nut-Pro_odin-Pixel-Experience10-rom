#!/bin/bash
# Run from the PE10 source root. smali/baksmali 2.5.2 and dependencies.
set -euo pipefail
D=$(dirname "$(realpath "$0")")
P=vendor/smartisan/msm8953-common/proprietary/priv-app/CNEService
J=prebuilts/jdk/jdk9/linux-x86/bin/java
CP=${SMALI_CP:-/usr/share/java/*}
T=$(mktemp -d)
cp "$D/guard.py" "$T/"
"$J" -cp "$CP" org.jf.baksmali.Main d "$P/CNEService.apk" -o "$T/src" -j 2
python3 "$T/guard.py"
"$J" -cp "$CP" org.jf.smali.Main a "$T/src" -j 2 -o "$T/classes.dex"
python3 - "$T" "$P" <<'PY'
from pathlib import Path
import sys,zipfile
d,p=map(Path,sys.argv[1:])
with zipfile.ZipFile(p/'CNEService.apk') as a,zipfile.ZipFile(d/'CNEService-odin.apk','w') as b:
 for n in a.namelist():
  if not n.startswith('META-INF/'): b.writestr(n,(d/n).read_bytes() if n=='classes.dex' else a.read(n))
PY
install -m644 "$T/CNEService-odin.apk" "$P/CNEService-odin.apk"
