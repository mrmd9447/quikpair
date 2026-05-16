#!/usr/bin/env python3
"""
Complete Flutter project restructuring script
Executes directory creation and file movement
"""

import os
import sys
import shutil
from pathlib import Path

def main():
    # Project paths
    project_root = r'c:\Users\mrmd\Documents\newserviceapp\quikpair'
    lib_path = os.path.join(project_root, 'lib')
    
    print(f"Project root: {project_root}")
    print(f"Lib path: {lib_path}")
    print()
    
    if not os.path.exists(lib_path):
        print(f"ERROR: {lib_path} does not exist!")
        return 1
    
    # Define directories to create
    dirs_to_create = [
        'presentation/providers',
        'presentation/pages/auth',
        'presentation/pages/dashboard',
        'presentation/pages/repair',
        'presentation/widgets',
        'data/models',
        'data/repositories',
    ]
    
    print("=" * 60)
    print("CREATING DIRECTORIES")
    print("=" * 60)
    
    created_count = 0
    for dir_path in dirs_to_create:
        full_path = os.path.join(lib_path, dir_path)
        
        if os.path.exists(full_path):
            print(f"✓ Already exists: {dir_path}")
        else:
            try:
                Path(full_path).mkdir(parents=True, exist_ok=True)
                print(f"✓ Created: {dir_path}")
                created_count += 1
            except Exception as e:
                print(f"✗ Failed to create {dir_path}: {e}")
                return 1
    
    print()
    print("=" * 60)
    print("MOVING FILES")
    print("=" * 60)
    
    src_file = os.path.join(lib_path, 'providers', 'auth_provider.dart')
    dst_file = os.path.join(lib_path, 'presentation', 'providers', 'auth_provider.dart')
    
    if os.path.exists(src_file):
        try:
            shutil.move(src_file, dst_file)
            print(f"✓ Moved: providers/auth_provider.dart")
            print(f"         → presentation/providers/auth_provider.dart")
        except Exception as e:
            print(f"✗ Failed to move file: {e}")
            return 1
    else:
        print(f"ℹ File not found: {src_file}")
        print(f"  (File may have already been moved)")
    
    print()
    print("=" * 60)
    print("FINAL DIRECTORY STRUCTURE")
    print("=" * 60)
    print()
    
    # Print tree structure
    for root, dirs, files in os.walk(lib_path):
        # Calculate depth
        level = root.replace(lib_path, '').count(os.sep)
        indent = '  ' * level
        
        # Print directory
        dir_name = os.path.basename(root)
        if dir_name == '':
            dir_name = 'lib/'
        else:
            dir_name += '/'
        
        print(f"{indent}{dir_name}")
        
        # Print files in this directory
        sub_indent = '  ' * (level + 1)
        for file in sorted(files):
            print(f"{sub_indent}{file}")
    
    print()
    print("=" * 60)
    print("✓ RESTRUCTURING COMPLETE!")
    print("=" * 60)
    
    return 0

if __name__ == '__main__':
    sys.exit(main())
