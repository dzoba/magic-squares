"""Run from the paper directory. Standard library, arbitrary precision."""
from hashlib import sha256
from pathlib import Path
import re
def check(path):
    k,t,n = re.fullmatch(r'(\d+)([ms])(\d+)\.txt',path.name).groups()
    k,n=int(k),int(n)
    rows=path.read_bytes().splitlines()
    if len(rows)!=n or any(not re.fullmatch(rb' *[1-9][0-9]*(?: +[1-9][0-9]*)* *',r) or len(r.split())!=n for r in rows):
        raise ValueError(path)
    bases=[[int(v) for v in row.split()] for row in rows]
    unique={v for row in bases for v in row}
    if len(unique)!=n*n: raise ValueError('repetition')
    x=[[v**k for v in row] for row in bases]
    S=sum(x[0])
    if any(sum(v)!=S for v in [*x,*zip(*x)]): raise ValueError('row or column')
    d=sum(x[i][i] for i in range(n)),sum(x[i][n-1-i] for i in range(n))
    if (t=='m' and d!=(S,S)) or (t=='s' and S in d): raise ValueError('diagonal classification')
    return (k,t,n,len(unique),min(unique),max(unique),S,*d)
if __name__=='__main__':
    data=Path('data')
    seen=set()
    for line in (data/'SHA256SUMS').read_text().splitlines():
        h,name=line.split()
        if name in seen or '/' in name or sha256((data/name).read_bytes()).hexdigest()!=h: raise ValueError(name)
        seen.add(name)
        print(*check(data/name))
    if len(seen)!=18 or seen!={p.name for p in data.glob('*.txt')}: raise ValueError('file set')
