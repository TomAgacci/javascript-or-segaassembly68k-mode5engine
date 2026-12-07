import sys
from pathlib import Path
p=Path(sys.argv[1]); data=bytearray(p.read_bytes())
if len(data)<0x200: raise SystemExit('ROM too small')
checksum=sum(int.from_bytes(data[i:i+2],'big') for i in range(0x200,len(data)-1,2))&0xffff
data[0x18e:0x190]=checksum.to_bytes(2,'big'); p.write_bytes(data)
print(f'checksum {checksum:04X}')
