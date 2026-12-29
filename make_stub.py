#!/usr/bin/env python3
# SDK 中 CoreLocation 只有 v3 tbd，本机真 ld64-609 不解析文本 tbd。
# 从 tbd 导出符号生成桩 dylib，install-name 指向 iOS 真实路径，运行时由 dyld cache 提供真实现。
import os, re, subprocess

SDK = os.path.expanduser('~/theos/sdks/iPhoneOS9.3.sdk')
TBD = os.path.join(SDK, 'System/Library/Frameworks/CoreLocation.framework/CoreLocation.tbd')
OUT = os.path.join(SDK, 'System/Library/Frameworks/CoreLocation.framework/CoreLocation')
LL = '/tmp/cl_stub.ll'
O = '/tmp/cl_stub.o'

text = open(TBD).read()
all_syms = set(re.findall(r'\b(_[A-Za-z0-9_$]+)\b', text))
m = re.search(r'objc-classes:\s*\[([^\]]*)\]', text)
objc = set(re.findall(r'\b(_[A-Za-z0-9_$]+)\b', m.group(1))) if m else set()
# Mach-O 符号 _foo 在 LLVM IR 中为 @foo；objc 类 Mach-O 符号 _OBJC_CLASS_$_Cls 对应 @OBJC_CLASS_$_Cls
ir_names = sorted({s[1:] for s in all_syms - objc} | {'OBJC_CLASS_$_' + c[1:] for c in objc})
lines = ['target triple = "thumbv7-apple-ios6.0.0"']
for name in ir_names:
    lines.append(f'@{name} = global i8 0')
open(LL, 'w').write('\n'.join(lines) + '\n')

clang = '/usr/bin/clang-18'
subprocess.check_call([clang, '-target', 'armv7-apple-ios6.0', '-c', LL, '-o', O])
if os.path.exists(OUT):
    os.remove(OUT)
subprocess.check_call([
    clang, '-target', 'armv7-apple-ios6.0', '-isysroot', SDK,
    '-fuse-ld=' + os.path.expanduser('~/theos/toolchain/linux/iphone/ld64wrap'),
    '-dynamiclib',
    '-Wl,-install_name,/System/Library/Frameworks/CoreLocation.framework/CoreLocation',
    '-o', OUT, O, '-lSystem'
])
print('stub dylib:', OUT, len(ir_names), 'symbols')
