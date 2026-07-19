module.exports = {
  // Fix lint issues, format staged TypeScript files, then type-check the complete project without writing build output.
  "**/*.{ts,tsx}": ["eslint --cache --fix", "prettier --write", () => "tsc --noEmit"],
}
