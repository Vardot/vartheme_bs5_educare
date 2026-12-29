<img src="logo.png" alt="Vartheme BS5 Educare" width="220">

# Vartheme BS5 Educare
[![pipeline status](https://git.drupalcode.org/project/vartheme_bs5_educare/badges/1.0.x/pipeline.svg)](https://git.drupalcode.org/project/vartheme_bs5_educare/-/pipelines)
[![Vartheme BS5 Educare](https://img.shields.io/gitlab/v/tag/project%2Fvartheme_bs5_educare?gitlab_url=https%3A%2F%2Fgit.drupalcode.org&filter=1.0.*&sort=semver&label=Vartheme%20BS5%20Educare&labelColor=001d38&color=0d6efc&style=flat-square)](https://git.drupalcode.org/project/vartheme_bs5_educare/-/tags)

> **1.1.x is the Drupal 12 line** (`1.1.x-dev`, no release yet). It supports Drupal 12 only. Drupal 11 sites update to 1.0.x first, upgrade to Drupal 12, then move to 1.1.x.

The Bootstrap 5 front-end theme for the Educare site template, with an education-focused design system.

## Requirement

After creating a **Varbase 11** or a **Drupal CMS** project with DDEV, require and enable Vartheme BS5 Educare:

```bash
ddev composer require drupal/vartheme_bs5_educare:1.0.x-dev
ddev drush theme:install vartheme_bs5_educare
ddev drush config:set system.theme default vartheme_bs5_educare -y
ddev drush cache:rebuild
```

It is the Bootstrap 5 front-end theme for the [Educare](https://www.drupal.org/project/educare) site template, cloned from [Vartheme BS5](https://www.drupal.org/project/vartheme_bs5) (Single Directory Components + Storybook).

## Content Security Policy

The footer Copy link runs through htmx `hx-on`, which uses eval. A site that enables a strict Content Security Policy needs `'unsafe-eval'` in `script-src` for it to work.

## Email logo

`logo-email.png` is `logo.svg` as a 99×30 PNG, for HTML emails. Many email clients (Gmail, Outlook) do not show SVG images, so a PNG is needed there. It keeps the site logo's displayed size because the email template sets no width on the logo. Educare points the Easy Email Theme logo at it.

## Right-to-left languages
Pages follow the direction of their language. Add a language such as Arabic at
Configuration > Regional and language > Languages, and its pages are drawn from right to left:
layout, spacing, arrows, sliders and tabs, with an Arabic font. There is nothing to switch on in
the theme. Place the core "Language switcher" block to let visitors change the language.

In custom SCSS write left and right as usual. The build turns them into the start and end of the
text, and mirrors what is left. Put `/* rtl:ignore */` before a declaration that must not turn.

## Learn More

- [Issue #3607229](https://www.drupal.org/project/vartheme_bs5_educare/issues/3607229)
- [Vartheme BS5](https://www.drupal.org/project/vartheme_bs5)
