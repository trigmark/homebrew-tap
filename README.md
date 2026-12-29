# Trigmark, for Homebrew

This is a Homebrew tap. It holds the formula of Trigmark, a local code-intelligence engine for AI coding agents, and each release of the built program. The program's source is not here.

All rights reserved. No licence is granted.

You can view and fork this repository under GitHub's terms, and you are given nothing beyond that. The libraries in the program are under their own licences, which each release holds in `licences/` and `NOTICE`.

## Install

On a Mac with Apple Silicon, and the macOS that the formula names or a later one:

```sh
brew install trigmark/tap/trigmark
```

The full name makes Homebrew trust this one formula, and no other step is needed: no sign-in to GitHub and no Rust.

The machine must reach what Homebrew itself needs, `github.com`, and the other host that GitHub sends a release's file from. Homebrew may ask for Apple's Command Line Tools.

The program itself makes no network connection, and checks for no update. Homebrew uses the network to install it and to upgrade it.

A plugin for Claude Code is installed with it. Its README, which also says what to do after `brew upgrade`, is printed by:

```sh
cat "$(brew --prefix)/opt/trigmark/share/trigmark/plugin/README.md"
```

## The order of a release

Each step is done by the owner of this tap, or on their word for that release.

1. The version is tagged in the source's repository, and the release workflow is run for the tag.
2. The workflow's artifact is downloaded and unzipped, and the SHA-256 of the archive in it is compared with the one the run printed.
3. The archive is unpacked and looked at, and is checked together with a checkout of this tap, by the script that checks what a release makes public.
4. At the first release, this README is committed, as the tap's first commit.
5. A release of this repository is made, named `trigmark-<version>`, with the archive as its file.
6. That file is downloaded again, with no sign-in, and its SHA-256 is compared once more.
7. The formula is committed here, with the release's version, digest and least macOS.

A published file is never replaced. A fault in a release gets a new version.
