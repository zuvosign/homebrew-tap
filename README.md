# ZuvoSign Homebrew tap

The `zuvosign` command for macOS and Linux: send PDF files for signature, see where a request stands, download
signed files and verify signed PDFs, through the ZuvoSign API.

```
brew install zuvosign/tap/zuvosign
```

If Homebrew asks you to trust the tap first, run `brew trust zuvosign/tap` and install again.

Then make an API key in ZuvoSign, Developers, API keys, with the read, files, write and send permissions, and keep it in the environment (never as a flag):

```
export ZUVOSIGN_API_KEY=zs_test_...
zuvosign whoami
zuvosign send offer-letter.pdf --to "Lena Ortiz <lena.ortiz@example.com>"
```

A test key emails nobody. `zuvosign --help` lists every command. Guide:
https://zuvosign.com/developers/docs

The formula installs one file, built by the release workflow of github.com/zuvosign/zuvosign-node, which also
publishes the SHA-256 of every file. Updates arrive with `brew upgrade zuvosign`.

Security reports: hello@zuvosign.com with "Security" in the subject. MIT licence.
