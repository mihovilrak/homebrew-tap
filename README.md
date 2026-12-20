# mihovilrak/tap

Homebrew formulae for my command line tools.

| Tool | What it does | Install |
| --- | --- | --- |
| [LensQuery](https://github.com/mihovilrak/lensquery) | Search the text inside your images, offline | `brew install mihovilrak/tap/lensquery` |
| [Photorg](https://github.com/mihovilrak/photorg) | Sort photos into folders by date and place | `brew install mihovilrak/tap/photorg` |

Each formula is updated by the release workflow of its own repo. The test
workflow here installs, tests and audits every formula on macOS (Intel and
Apple Silicon) and Linux (x86_64 and ARM) on every change and once a week.

Photorg used to live in `mihovilrak/homebrew-photorg`. If you installed it from
there, switch with:

```
brew uninstall photorg
brew untap mihovilrak/photorg
brew install mihovilrak/tap/photorg
```
