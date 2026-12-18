# ayushbhargava220/homebrew-tap

```bash
brew install --cask ayushbhargava220/tap/letitcook
```

Uninstall (also restores normal sleep and removes the sudo rule):

```bash
brew uninstall --cask letitcook
brew uninstall --zap --cask letitcook   # also settings and logs
```

After each release `vX.Y.Z`: `./update-cask.sh X.Y.Z && git commit -am "letitcook X.Y.Z" && git push`
