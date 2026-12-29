#!/bin/bash
set -e
ROOT="$(cd "$(dirname "$0")" && pwd)"
VMX="C:/Users/Administrator/.workbuddy/skills/ios6-theos-builder/scripts/vmx.py"
DEB="huangrant2020.apps.whereami_1.0-1_iphoneos-arm.deb"
IPA="whereami.ipa"
cd "$ROOT"
python sync.py
python "$VMX" "cd /home/zz/projects/WhereAmI && python3 make_stub.py && export THEOS=/home/zz/theos && make clean >/dev/null 2>&1 && rm -f packages/*.deb && make package 2>&1 | tail -4 && rm -rf /tmp/pk && mkdir -p /tmp/pk/Payload && cp -r .theos/obj/debug/whereami.app /tmp/pk/Payload/ && cd /tmp/pk && zip -qry $IPA Payload && cp $IPA /home/zz/projects/WhereAmI/packages/ && echo ===IPA=== && base64 -w0 $IPA && echo ===DEB=== && base64 -w0 /home/zz/projects/WhereAmI/packages/$DEB" > _out_b64.txt
python -c "
import base64, re, sys
p = sys.argv[1].rstrip('/') + '/'
s=open(p+'_out_b64.txt', encoding='utf-8', errors='ignore').read()
ipa = s.split('===IPA===')[1].split('===DEB===')[0]
deb = s.split('===DEB===')[1]
def take(x):
    return base64.b64decode(''.join(l.strip() for l in x.splitlines() if re.fullmatch(r'[A-Za-z0-9+/=]{100,}', l.strip())))
d1, d2 = take(ipa), take(deb)
open(p+'$IPA','wb').write(d1)
open(p+'$DEB','wb').write(d2)
print('ipa', len(d1), 'deb', len(d2))
" "$ROOT"
