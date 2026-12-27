# ReadKnit Homebrew tap

Install the [ReadKnit CLI](https://github.com/ReadKnit/rknit) on macOS or Linux with [Homebrew](https://brew.sh).

```sh
brew tap readknit/tap
brew trust --formula readknit/tap/rknit
brew install readknit/tap/rknit
rknit --version
```

The trust command applies only to this formula. Skip it on older Homebrew versions without `brew trust`. Homebrew builds the CLI from source. The first install can take several minutes.

To update an existing installation, run `brew update && brew upgrade rknit`.

## Updating the formula

After a stable release, update the tag in the archive URL in `Formula/rknit.rb` and replace the SHA-256 checksum with the digest of that archive. From a checkout registered with `brew tap readknit/tap`, verify the change before publishing.

```sh
brew reinstall --build-from-source readknit/tap/rknit
brew test readknit/tap/rknit
```
