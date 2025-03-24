<div align="center">

# asdf-glooctl [![Build](https://github.com/day0ops/asdf-glooctl/actions/workflows/build.yml/badge.svg)](https://github.com/day0ops/asdf-glooctl/actions/workflows/build.yml) [![Lint](https://github.com/day0ops/asdf-glooctl/actions/workflows/lint.yml/badge.svg)](https://github.com/day0ops/asdf-glooctl/actions/workflows/lint.yml)

[glooctl](https://github.com/day0ops/asdf-glooctl-2) plugin for the [asdf version manager](https://asdf-vm.com).

</div>

# Contents

- [Dependencies](#dependencies)
- [Install](#install)
- [Contributing](#contributing)
- [License](#license)

# Dependencies

**TODO: adapt this section**

- `bash`, `curl`, `tar`, and [POSIX utilities](https://pubs.opengroup.org/onlinepubs/9699919799/idx/utilities.html).
- `SOME_ENV_VAR`: set this environment variable in your shell config to load the correct version of tool x.

# Install

Plugin:

```shell
asdf plugin add glooctl
# or
asdf plugin add glooctl https://github.com/day0ops/asdf-glooctl.git
```

glooctl:

```shell
# Show all installable versions
asdf list-all glooctl

# Install specific version
asdf install glooctl latest

# Set a version globally (on your ~/.tool-versions file)
asdf global glooctl latest

# Now glooctl commands are available
glooctl version
```

Check [asdf](https://github.com/asdf-vm/asdf) readme for more instructions on how to
install & manage versions.

# Contributing

Contributions of any kind welcome! See the [contributing guide](contributing.md).

[Thanks goes to these contributors](https://github.com/day0ops/asdf-glooctl/graphs/contributors)!

# License

See [LICENSE](LICENSE) © [Kasun Talwatta](https://github.com/day0ops/)
