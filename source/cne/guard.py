from pathlib import Path
import sys
d=Path(__file__).parent
f=d/'src/com/quicinc/cne/CNE$6.smali'
s=f.read_text()
k='    .line 2413\n    .local v3, "subs":[I\n'
assert s.count(k)==1 and ':cond_b5\n    add-int/lit8 v2, v2, 0x1' in s
f.write_text(s.replace(k,k+'''    if-eqz v3, :cond_b5
    array-length v4, v3
    if-eqz v4, :cond_b5

'''))
