# Figure

A statistic in large type, with an optional suffix and a short label, on a colored background.

## Bootstrap reference

> [Bootstrap 5.3 — Display headings](https://getbootstrap.com/docs/5.3/content/typography/#display-headings)

## What it does

Use this component when you need to:

- show one number that stands out, such as "120+" students
- count the number up when it scrolls into view

## Files

- `figure.component.yml` — component schema and props
- `figure.twig` — component template
- `figure.js` — counts the number up from 0
- `README.md` — usage notes and examples

## Props overview

### Content

- `number` (required): the number, with its letters and signs, such as `20k`, `$75M` or `1,200`; only the digits count up
- `suffix`: a character shown after the number; defaults to `+`
- `description` (required): a short label below the number

### Appearance

- `background_color`: Bootstrap background utility of the card
- `number_size`: `display-numbers`, or `display-1` to `display-6`; defaults to `display-numbers`
- `number_color`, `suffix_color`, `description_color`: Bootstrap text color utilities
- `description_size`: `fs-1` to `fs-6`; defaults to `fs-6`

## Available attributes

- `attributes` — HTML attributes for the root element
- `content_attributes` — HTML attributes for the wrapper with the vertical line

## Example

```twig
{% include 'vartheme_bs5_educare:figure' with {
  number: '120',
  suffix: '+',
  description: 'Degree programs',
  background_color: 'bg-primary'
} only %}
```

## Notes

- Without JavaScript, or when the visitor prefers reduced motion, the final number shows at once.
