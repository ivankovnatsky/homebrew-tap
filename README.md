# homebrew-tap

Custom Homebrew formulae and casks.

```console
brew tap ivankovnatsky/tap
brew trust --tap ivankovnatsky/tap
brew install ivankovnatsky/tap/rems
```

## Formulae

- `rems.rb` - Command-line tool for macOS Reminders, built from source with the
  Command Line Tools

New version of rems: push its tag, then set `tag` and `revision`
(`git rev-parse <tag>^{commit}`) in `Formula/rems.rb`.

## Casks

- `comet.rb` - Comet app cask

## Repo setup

Create repo:

```console
gh repo create ivankovnatsky/homebrew-tap --public --disable-wiki \
  --description "Homebrew formulae and casks"
git push -u origin main
```
