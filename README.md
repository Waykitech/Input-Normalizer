# Input Normalizer

A Dynamic Action plug-in for Oracle APEX 26.1 and later that cleans what users type or paste into page items: invisible characters, stray spaces, typographic quotes and dashes copied from Office or Excel, accents and letter case. Choose a preset and you don't need any JavaScript.

## Requirements

- Oracle APEX **26.1 or later**.
- No database objects: the JavaScript ships inside the plug-in.

## Installation

1. In App Builder, go to **Import**.
2. Choose `dist/dynamic_action_plugin_input_normalizer.sql`, set File Type to **Plug-in**, and click Next.
3. Pick the target application and click **Install**.

## Usage

1. Create a Dynamic Action with event **Change** (or **Lose Focus**) on the items to clean.
2. Add the action **Input Normalizer** and choose a **Preset**.
3. Set **Affected Elements** to the same items.

The item is only updated when the value actually changes.

## Presets

| Preset | What it does | Example |
|---|---|---|
| Safe | Replaces non-breaking spaces with normal spaces, removes zero-width characters and soft hyphens, applies Unicode NFC normalization and trims the value. | `" John "` → `"John"` |
| Office / Excel Paste | Safe, plus typographic quotes, dashes and the ellipsis converted to plain ASCII, and runs of spaces or tabs collapsed into one. Line breaks are kept. | `“Smith” – O’Neil…` → `"Smith" - O'Neil...` |
| Identifier | Safe, plus accents removed, uppercase, and every run of characters other than `A-Z`, `0-9` and `_` replaced with one underscore. | `Café Olé 2` → `CAFE_OLE_2` |
| Custom | Only the rules you switch on (see below). | |

### Custom rules

| Attribute | Default | Description |
|---|---|---|
| Clean Invisible Characters | Yes | Non-breaking spaces to spaces, removes zero-width characters and soft hyphens, NFC normalization. |
| Trim | Yes | Removes leading and trailing whitespace. |
| Collapse Spaces | Yes | Replaces every run of spaces and tabs with one space. |
| Remove Line Breaks | No | Replaces line breaks (and the spaces around them) with one space. |
| Plain Quotes and Dashes | Yes | Typographic quotes, primes, dashes, the minus sign and the ellipsis to ASCII. |
| Remove Accents | No | `á` → `a`, `ñ` → `n`. |
| Letter Case | Keep | Keep, Uppercase or Lowercase. |

## Event

When a value changes, the custom event `input-normalizer-change` fires on the item. In a Dynamic Action on that event, `this.data` is:

```json
{ "preset": "office", "before": " “Smith” ", "after": "\"Smith\"" }
```

## JavaScript API

```js
apexInputNormalizer.normalize(' Café ', { preset: 'identifier' });  // "CAFE"
```

## Notes

- This is input cleanup in the browser, not validation: always validate on the server as well.
- Use the Change or Lose Focus event. On Key Release or Input the cursor would jump to the end while typing.
- Works on items with a text value (Text Field, Textarea and similar). Items with multiple values are left alone.
- The Identifier preset only keeps Latin letters: letters from other alphabets become underscores.

## Project structure

```
src/        APEXlang source: plugin.apx, custom-attributes.apx, static-files/
dist/       Plug-in export, ready to import
tests/      Unit tests for the normalization rules
```

Run the tests with Node.js; no dependencies are needed:

```
node tests/normalize.test.js
```

## Authors and support

Input Normalizer is created and maintained by [Waykitech](https://github.com/Waykitech).
Report bugs and request features through [GitHub issues](https://github.com/Waykitech/Input-Normalizer/issues).

For other questions, contact us or follow our work:

- Website: [waykitech.com](https://waykitech.com)
- Email: [info@waykitech.com](mailto:info@waykitech.com)
- LinkedIn: [Waykitech](https://www.linkedin.com/company/waykitech/)
- YouTube: [@Waykitech](https://www.youtube.com/@Waykitech)
- X: [@Waykitech](https://x.com/Waykitech)

## License

[MIT](LICENSE). Copyright (c) 2026 Waykitech.

The JavaScript file begins with a one-line license banner (`/*! ... */`). Keep it when you copy or minify the file, as the MIT License requires the copyright notice to be preserved.
