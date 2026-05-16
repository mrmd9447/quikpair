#!/usr/bin/env dart

import 'dart:io';
import 'dart:async';

Future<void> main(List<String> args) async {
  final libDir = Directory(r'c:\Users\mrmd\Documents\newserviceapp\quikpair\lib');
  
  if (!libDir.existsSync()) {
    print('ERROR: ${libDir.path} does not exist!');
    exit(1);
  }
  
  final dirsToCreate = [
    'presentation/providers',
    'presentation/pages/auth',
    'presentation/pages/dashboard',
    'presentation/pages/repair',
    'presentation/widgets',
    'data/models',
    'data/repositories',
  ];
  
  print('Creating directory structure...\n');
  
  for (final dirPath in dirsToCreate) {
    final fullPath = '${libDir.path}\\$dirPath';
    final dir = Directory(fullPath);
    
    if (!dir.existsSync()) {
      dir.createSync(recursive: true);
      print('✓ Created: $dirPath');
    } else {
      print('• Already exists: $dirPath');
    }
  }
  
  // Move auth_provider.dart
  final srcFile = File('${libDir.path}\\providers\\auth_provider.dart');
  final dstFile = File('${libDir.path}\\presentation\\providers\\auth_provider.dart');
  
  if (srcFile.existsSync()) {
    try {
      srcFile.renameSync(dstFile.path);
      print('\n✓ Moved: providers/auth_provider.dart → presentation/providers/auth_provider.dart');
    } catch (e) {
      print('\n✗ Error moving file: $e');
      exit(1);
    }
  } else {
    print('\nℹ File not found: ${srcFile.path}');
  }
  
  print('\n✓ Restructuring complete!');
}
