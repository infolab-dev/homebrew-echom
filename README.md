# homebrew-echom

Homebrew tap for the [echom](https://github.com/infolab-dev/echom) client.

```sh
brew install infolab-dev/echom/echom
```

That installs `echom`. The server is deployed separately.

## Updating the formula

After a new [echom release](https://github.com/infolab-dev/echom/releases), set `version` in `Formula/echom.rb`, update the four download URLs, and replace the `sha256` values with the matching lines from that release's `SHA256SUMS`.
