# everforest-emacs

An Emacs port of [Everforest](https://github.com/sainnhe/everforest) by
[sainnhe](https://github.com/sainnhe) - a green based colour scheme
designed to be warm, soft and easy on the eyes.

Both variants are included, each in the three upstream contrast levels:

|         | `hard`    | `medium` (default) | `soft`    |
|---------|-----------|--------------------|-----------|
| `dark`  | `#272e33` | `#2d353b`          | `#333c43` |
| `light` | `#fffbef` | `#fdf6e3`          | `#f3ead3` |

Colours are taken verbatim from upstream's [`palette.md`][palette], and
the syntax semantics follow its highlight table: keywords are red,
operators and tags orange, types yellow, functions and strings green,
constants and macros aqua, identifiers blue, numbers and booleans
purple, comments grey.

[palette]: https://github.com/sainnhe/everforest/blob/master/palette.md

## Installation

### Manual

Copy the three `.el` files somewhere on your `custom-theme-load-path`:

```elisp
(add-to-list 'custom-theme-load-path "~/.emacs.d/themes/")

(load-theme 'everforest-dark t)
```

### `use-package` with a local checkout

```elisp
(use-package everforest-theme
  :load-path "~/src/everforest-emacs"
  :custom (everforest-background 'medium)
  :config (load-theme 'everforest-dark t))
```

### `straight.el` / `elpaca`

```elisp
(straight-use-package
 '(everforest-theme :type git :host github :repo "qezz/everforest-emacs"))

(load-theme 'everforest-dark t)
```

## Configuration

Every option lives in the `everforest` customisation group, and changing one
through `M-x customize` (or `setopt`) reloads the active theme immediately.

| Option | Default | Effect |
|---|---|---|
| `everforest-background` | `medium` | Contrast level: `hard`, `medium` or `soft` |
| `everforest-transparent-background` | `nil` | Leave the default background unspecified, for transparent terminals |
| `everforest-fringe-background` | `t` | When `nil`, the fringe and line numbers blend into the buffer |
| `everforest-italic-comments` | `t` | Italic comments |
| `everforest-italic-keywords` | `nil` | Italic keywords |
| `everforest-bold-constructs` | `nil` | Bold keywords and function names |
| `everforest-diagnostic-text-highlight` | `nil` | Give errors/warnings a coloured background, not just a wavy underline |
| `everforest-org-scale-headings` | `t` | Scale up Org and Markdown headings |
| `everforest-org-highlight-blocks` | `t` | Distinct background for Org source blocks |
| `everforest-colors-override` | `nil` | Alist of palette overrides |

Example:

```elisp
(setopt everforest-background 'hard
        everforest-italic-keywords t
        everforest-diagnostic-text-highlight t
        everforest-colors-override '((bg0 . "#1b1f21")))

(load-theme 'everforest-dark t)
```

## Licence

MIT, upstream Everforest. The palette is (c) sainnhe.
