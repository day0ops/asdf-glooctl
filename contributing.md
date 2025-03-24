# Contributing

Testing Locally:

```shell
asdf plugin test <plugin-name> <plugin-url> [--asdf-tool-version <version>] [--asdf-plugin-gitref <git-ref>] [test-command*]

# TODO: adapt this
asdf plugin test glooctl https://github.com/day0ops/asdf-glooctl.git "glooctl version"
```

Tests are automatically run in GitHub Actions on push and PR.
