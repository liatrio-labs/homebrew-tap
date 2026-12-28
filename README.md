# homebrew-tap
Homebrew formulae for InkUp (brew install liatrio-labs/tap/inkup)

## Factorio CLI

On macOS or Linux, use a GitHub account with SSH access to the internal
[Factorio repository](https://github.com/liatrio-labs/factorio).
Check access with `git ls-remote git@github.com:liatrio-labs/factorio.git HEAD`.

Install either channel or both. Homebrew builds each CLI from source.

```sh
brew install liatrio-labs/tap/factory
brew install liatrio-labs/tap/factory-dev
factory validate --help
factory-dev validate --help
```

Stable tracks a tagged release. Dev pins a commit from the dev branch.
Run `brew upgrade factory-dev` after the tap updates its pin. To follow the
branch directly, install with `brew install --HEAD liatrio-labs/tap/factory-dev`
instead and update with `brew upgrade --fetch-HEAD factory-dev`.

If you previously installed a binary manually, check `type -a factory-dev`
to see which copy your shell runs.
