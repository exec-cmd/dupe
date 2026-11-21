package dedup

import (
	"crypto/sha256"
	"encoding/hex"
	"fmt"
	"io"
	"os"
	"path/filepath"
)

func Dedup(dir string, depth int) error {
	if depth < 0 {
		return fmt.Errorf("depth must be >= 0")
	}

	seen := map[string]string{}

	return walk(dir, depth, seen)
}

func walk(dir string, depth int, seen map[string]string) error {
	entries, err := os.ReadDir(dir)
	if err != nil {
		return err
	}

	for _, entry := range entries {
		path := filepath.Join(dir, entry.Name())

		info, err := entry.Info()
		if err != nil {
			return err
		}

		if !entry.IsDir() {
			if !info.Mode().IsRegular() {
				continue
			}

			hash, err := fileHash(path)
			if err != nil {
				return err
			}

			if original, exists := seen[hash]; exists {
				if err := os.Remove(path); err != nil {
					return fmt.Errorf("remove %s (duplicate of %s): %w",
						path, original, err)
				}
				continue
			}

			seen[hash] = path
			continue
		}

		if depth > 0 {
			if err := walk(path, depth-1, seen); err != nil {
				return err
			}
		}
		continue
	}

	return nil
}

func fileHash(path string) (string, error) {
	f, err := os.Open(path)
	if err != nil {
		return "", err
	}
	defer f.Close()

	h := sha256.New()
	if _, err := io.Copy(h, f); err != nil {
		return "", err
	}

	return hex.EncodeToString(h.Sum(nil)), nil
}
