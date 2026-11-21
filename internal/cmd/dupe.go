package cmd

import (
	"github.com/exec-cmd/dupe/internal/dedup"
	"github.com/spf13/cobra"
)

var depthLevel int

var dupeCommand = &cobra.Command{
	Short: "Delete files with duplicate content in a directory",
	Long: `Hash every file in <dir> with SHA-256 and permanently delete each file
whose content was already seen. The first file found is kept.
There is no dry run and no trash: back up the directory first.`,

	Use:          "dedup <dir>",
	SilenceUsage: true,
	Args:         cobra.ExactArgs(1),

	RunE: runE,
}

func runE(cmd *cobra.Command, args []string) error {
	if err := dedup.Dedup(args[0], depthLevel); err != nil {
		return err
	}
	return nil
}

func init() {
	dupeCommand.Flags().IntVarP(&depthLevel, "depth", "d", 0, "subdirectory levels to descend into (0 = only <dir>)")

	rootCmd.AddCommand(dupeCommand)
}
