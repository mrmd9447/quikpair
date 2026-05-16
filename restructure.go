package main

import (
	"fmt"
	"io/ioutil"
	"os"
	"path/filepath"
)

func createDirs() {
	libPath := `c:\Users\mrmd\Documents\newserviceapp\quikpair\lib`
	
	dirs := []string{
		`presentation\providers`,
		`presentation\pages\auth`,
		`presentation\pages\dashboard`,
		`presentation\pages\repair`,
		`presentation\widgets`,
		`data\models`,
		`data\repositories`,
	}
	
	fmt.Println("Creating directories...")
	for _, dir := range dirs {
		fullPath := filepath.Join(libPath, dir)
		err := os.MkdirAll(fullPath, 0755)
		if err != nil {
			fmt.Printf("✗ Error creating %s: %v\n", dir, err)
		} else {
			fmt.Printf("✓ Created: %s\n", dir)
		}
	}
	
	// Move file
	srcFile := filepath.Join(libPath, `providers\auth_provider.dart`)
	dstFile := filepath.Join(libPath, `presentation\providers\auth_provider.dart`)
	
	if _, err := os.Stat(srcFile); err == nil {
		content, err := ioutil.ReadFile(srcFile)
		if err != nil {
			fmt.Printf("✗ Error reading file: %v\n", err)
			return
		}
		
		err = ioutil.WriteFile(dstFile, content, 0644)
		if err != nil {
			fmt.Printf("✗ Error writing file: %v\n", err)
			return
		}
		
		err = os.Remove(srcFile)
		if err != nil {
			fmt.Printf("✗ Error removing source: %v\n", err)
			return
		}
		
		fmt.Println("\n✓ Moved: providers/auth_provider.dart → presentation/providers/auth_provider.dart")
	}
	
	fmt.Println("\n✓ Restructuring complete!")
}

func main() {
	createDirs()
}
