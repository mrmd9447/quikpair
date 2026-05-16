import os
import shutil
import sys

base = r'c:\Users\mrmd\Documents\newserviceapp\quikpair\lib'

# Directory structure
dirs = [
    r'presentation\providers',
    r'presentation\pages\auth',
    r'presentation\pages\dashboard',
    r'presentation\pages\repair',
    r'presentation\widgets',
    r'data\models',
    r'data\repositories'
]

print("Creating directory structure...")
for d in dirs:
    full_path = os.path.join(base, d)
    try:
        os.makedirs(full_path, exist_ok=True)
        print(f"✓ {full_path}")
    except Exception as e:
        print(f"✗ Error creating {full_path}: {e}")
        sys.exit(1)

# File operations
src = os.path.join(base, r'providers\auth_provider.dart')
dst = os.path.join(base, r'presentation\providers\auth_provider.dart')

print(f"\nMoving file...")
if os.path.exists(src):
    try:
        shutil.move(src, dst)
        print(f"✓ Moved {src}")
        print(f"         → {dst}")
    except Exception as e:
        print(f"✗ Error moving file: {e}")
        sys.exit(1)
else:
    print(f"✗ Source file not found: {src}")
    sys.exit(1)

print("\n✓ Restructuring complete!")

# List final structure
print("\nFinal directory structure:")
for root, dirs_list, files in os.walk(base):
    level = root.replace(base, '').count(os.sep)
    indent = ' ' * 2 * level
    print(f'{indent}{os.path.basename(root)}/')
    sub_indent = ' ' * 2 * (level + 1)
    for file in files:
        print(f'{sub_indent}{file}')
