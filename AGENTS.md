# Repository preferences

- Prefer flake inputs over `fetchurl` when fetching Git repositories; use `fetchurl` for a Git repository only when necessary.
- Use flake inputs only for Git repositories unless there is a compelling reason to fetch another kind of source as an input.
