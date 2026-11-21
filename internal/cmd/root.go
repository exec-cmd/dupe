package cmd

import (
	"github.com/spf13/cobra"
	"os"
)

var rootCmd = &cobra.Command{
	Use:   "dupe",
	Short: "Find and remove duplicate files by content",
	Long:  "dupe finds and removes duplicate files by SHA-256 content hash.",
}

func Execute() {
	if err := rootCmd.Execute(); err != nil {
		os.Exit(1)
	}
}
