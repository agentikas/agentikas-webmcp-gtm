# Contributing to Agentikas WebMCP GTM Template

## Making changes to the template

1. Open your Google Tag Manager account
2. Create a web container (or use an existing one)
3. Import `template.tpl` into the template editor
4. Make your changes in the editor
5. Export the template
6. Replace the contents of `template.tpl` with the exported file
7. Submit a pull request

**Important**: Always use the GTM template editor to make changes. Do not hand-edit `template.tpl` directly.

## Publishing new versions

To publish a new version to the GTM Community Template Gallery:

1. Make your changes to `template.tpl` via the editor
2. Commit the changes
3. Copy the commit SHA
4. Add it to `metadata.yaml` under `versions`:

```yaml
versions:
  - sha: YOUR_COMMIT_SHA
    changeNotes: "Description of changes"
```

5. Commit the `metadata.yaml` update
6. The update will appear in the gallery within 2-3 days

## Questions?

Open an issue or contact us at [agentikas.ai](https://agentikas.ai).
