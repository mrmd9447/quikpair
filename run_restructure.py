#!/usr/bin/env python
import os
import shutil

# Execute the restructuring
os.chdir(r'c:\Users\mrmd\Documents\newserviceapp\quikpair')

base = 'lib'

# Create directories
dirs = [
    'presentation/providers',
    'presentation/pages/auth',
    'presentation/pages/dashboard',
    'presentation/pages/repair',
    'presentation/widgets',
    'data/models',
    'data/repositories'
]

for d in dirs:
    path = os.path.join(base, d)
    os.makedirs(path, exist_ok=True)

# Move file
src = os.path.join(base, 'providers/auth_provider.dart')
dst = os.path.join(base, 'presentation/providers/auth_provider.dart')

if os.path.exists(src):
    shutil.move(src, dst)

# Print structure
print("Directory structure created successfully!")
