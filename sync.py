#!/usr/bin/env python3
import os, sys, glob, base64, subprocess

VMX = r'C:\Users\Administrator\.workbuddy\skills\ios6-theos-builder\scripts\vmx.py'
LOCAL = os.path.dirname(os.path.abspath(__file__))
REMOTE = '/home/zz/projects/WhereAmI'

default_files = [
    'makefile', 'control', 'entitlements.plist', 'make_stub.py',
    'main.m', 'AppDelegate.h', 'AppDelegate.m',
    'RootViewController.h', 'RootViewController.m', 'stub_libc.c',
    'Resources/Info.plist', 'Resources/Default.png', 'Resources/Default@2x.png',
    'Resources/Default-568h@2x.png', 'Resources/Icon.png', 'Resources/Icon@2x.png',
    'Resources/Icon-72.png', 'Resources/Icon-72@2x.png',
]
files = sys.argv[1:] or default_files + sorted(
    p.replace('\\', '/') for p in glob.glob('Resources/*.lproj/*.strings'))
lines = ['mkdir -p ' + REMOTE + '/Resources', 'cd ' + REMOTE]
for f in files:
    data = base64.b64encode(open(os.path.join(LOCAL, f), 'rb').read()).decode()
    lines.append('mkdir -p ' + REMOTE + '/' + os.path.dirname(f))
    lines.append(f"echo '{data}' | base64 -d > {REMOTE}/{f}")
    lines.append(f'chmod 644 {REMOTE}/{f}')
script = '\n'.join(lines) + '\n'
tmp = os.path.join(os.environ.get('TEMP', '/tmp'), '_wb_sync_gps.sh')
open(tmp, 'w', encoding='utf-8').write(script)
sys.exit(subprocess.run([sys.executable, VMX, '-f', tmp]).returncode)
