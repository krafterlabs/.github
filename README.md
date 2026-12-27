# krafterlabs/.github

Organization-wide defaults for [Krafter Labs](https://github.com/krafterlabs).

This repository is public. It holds only files meant to be seen by everyone, and nothing about private products.

| File | Purpose |
|---|---|
| [`profile/README.md`](profile/README.md) | The public profile shown on the [organization page](https://github.com/krafterlabs) |
| [`CODE_OF_CONDUCT.md`](CODE_OF_CONDUCT.md) | Default code of conduct for repositories that do not define their own |
| [`SECURITY.md`](SECURITY.md) | Default security policy and how to report a vulnerability |
| [`SUPPORT.md`](SUPPORT.md) | Where to get help, report bugs and request features |
| [`pull_request_template.md`](pull_request_template.md) | Default pull request description for repositories that do not define their own |
| [`.github/ISSUE_TEMPLATE/`](.github/ISSUE_TEMPLATE) | The only copy of the issue forms: Bug, Feature, Story, Task, Epic |

GitHub applies these files to every organization repository that lacks its own copy.

## Issue forms

Do not add an `ISSUE_TEMPLATE` folder to any other repository: one file there, even `config.yml`, hides all of these.

Each form assigns the issue to the owner. Boards pick issues up by auto-add: `community` goes to the public Krafter Labs Roadmap, private work to a separate private board. The forms name no board, so private work never lands on the public one.

## Editing the profile

1. Edit `profile/README.md` and open a pull request.
2. Keep it public-safe. Do not name private repositories, internal tools, customers or unreleased details.
3. Merge to `master`. The organization page updates automatically.

## License

[MIT](https://github.com/krafterlabs/community/blob/master/LICENSE)
