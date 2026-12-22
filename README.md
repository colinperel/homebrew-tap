# Colin Perel’s Homebrew tap

Install [trova](https://github.com/colinperel/trova), a terminal client for
Prowlarr, on macOS or Linux with current Homebrew:

```sh
brew install colinperel/tap/trova
trova --version
```

Homebrew builds trova from source with Rust and links it to GNU Readline.
The first build can take several minutes. Keep Readline installed.
See the [quick start](https://github.com/colinperel/trova#quick-start) to
connect to Prowlarr.

To upgrade:

```sh
brew update
brew upgrade colinperel/tap/trova
```

## Maintaining the tap

Add formulae under `Formula/`. Bump trova manually after a source release:

1. Confirm the published tag points to the intended commit. Download the
   new tag archive using the URL pattern in `Formula/trova.rb`. Verify the
   contents against the commit and compute `shasum -a 256 <archive>`.
2. Update `url` and `sha256` together. Homebrew infers the version from the URL.
3. Test the committed checkout in a clean Homebrew environment before merging:

```sh
brew tap colinperel/tap "file://$PWD"
formula=colinperel/tap/trova
brew trust --formula "$formula"
brew style "$formula"
brew audit --strict "$formula"
brew install --build-from-source "$formula"
brew test "$formula"
brew linkage --test "$formula"
brew linkage "$formula"
```

Check that the linked libraries include Homebrew’s `libreadline`. The formula
test verifies the version and creates a private starter config in a temporary
directory without Prowlarr credentials. CI repeats these checks on macOS and
Linux. This tap does not build bottles or publish binaries.

After local testing, remove the test install and local tap so future installs
fetch from GitHub instead of your checkout:

```sh
brew uninstall colinperel/tap/trova
brew untap colinperel/tap
```
