# Contributing

Keep the shared skill and Mac helper in one place. If you change the plugin name, version or description, update both manifests together.

On a Mac with Swift and Python 3, run the local checks from the repository root.

```sh
bash tests/check.sh
```

The checks do not send a task. For manual verification use the [sample invoices](examples/invoices.html) and follow the [demo instructions](README.md#try-the-offline-demo). Describe which client you tested and separate local checks from live results.

Open a pull request with the problem, the change and the evidence. Keep personal paths, account data and private screen content out of examples and logs. Preserve the local approval step and the rule against automatic retries.

For sensitive findings, follow [SECURITY.md](SECURITY.md).
