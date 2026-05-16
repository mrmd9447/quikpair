#!/usr/bin/env python3
import subprocess
import sys
import os

try:
    # Test Python version
    print(f"Python version: {sys.version}")
    print(f"Python executable: {sys.executable}")
    print(f"Current directory: {os.getcwd()}")
    print()
    
    # Change to project directory
    os.chdir(r'c:\Users\mrmd\Documents\newserviceapp\quikpair')
    print(f"Changed to: {os.getcwd()}")
    print()
    
    # Now run the restructuring
    print("Executing restructuring...")
    
    import os
    import shutil
    from pathlib import Path
    
    lib_path = 'lib'
    
    dirs_to_create = [
        'presentation/providers',
        'presentation/pages/auth',
        'presentation/pages/dashboard',
        'presentation/pages/repair',
        'presentation/widgets',
        'data/models',
        'data/repositories',
    ]
    
    for dir_path in dirs_to_create:
        full_path = os.path.join(lib_path, dir_path)
        Path(full_path).mkdir(parents=True, exist_ok=True)
        print(f"✓ {dir_path}")
    
    # Move file
    src = os.path.join(lib_path, 'providers', 'auth_provider.dart')
    dst = os.path.join(lib_path, 'presentation', 'providers', 'auth_provider.dart')
    
    if os.path.exists(src):
        shutil.move(src, dst)
        print(f"\n✓ Moved auth_provider.dart")
    
    print(f"\n✓ RESTRUCTURING COMPLETE!")
    
except Exception as e:
    print(f"ERROR: {e}", file=sys.stderr)
    import traceback
    traceback.print_exc()
    sys.exit(1)
