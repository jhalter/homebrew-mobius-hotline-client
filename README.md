# Homebrew Tap for Mobius Hotline client

This repository is a Homebrew Tap for [mobius-hotline-client](https://github.com/jhalter/mobius-hotline-client).

## How do I install these formulae?

`brew install jhalter/mobius-hotline-client/mobius-hotline-client`

Or `brew tap jhalter/mobius-hotline-client` and then `brew install mobius-hotline-client`.

The client is compiled from source during installation, which avoids macOS notarization prompts for downloaded binaries.

## Configuration

On first launch, the client creates a default configuration at:

```
~/.mobius-client-config.yaml
```

The file lives in your home directory, outside the Homebrew prefix, so upgrades and reinstalls never touch it and your settings and bookmarks are preserved. Most settings can be changed from inside the client. See the [mobius-hotline-client README](https://github.com/jhalter/mobius-hotline-client#configuration) for configuration options.

## Running

```
mobius-hotline-client
```

To use a different config file:

```
mobius-hotline-client -config ./my-config.yaml
```

## Updates

New versions of this formula are committed automatically by a release workflow in the [mobius-hotline-client](https://github.com/jhalter/mobius-hotline-client) repository.
