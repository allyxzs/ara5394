# 📵 ARA 5394 · Curator · Balanced Screen Time

[![CI](https://github.com/allyxzs/ara5394/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5394/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5394/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5394/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5394/)

## About
A local-first, trilingual mind agent for **Balanced Screen Time** in the **Curator** role. Explore traditions, etiquette and budget ideas.

- 📵 Balanced Screen Time goals
- 📵 Balanced Screen Time kit
- 📵 Balanced Screen Time calendar
- 📵 Balanced Screen Time favorites

## Screenshot
![ARA 5394 screenshot](docs/screenshot.png)

## Demo
![ARA 5394 demo](docs/demo.gif)

## How to use
Open the live page, pick English, Português or Español (your choice is saved), and use the tools on the page. Your entries are saved automatically in this browser.

## Privacy & limits
Everything runs locally: data stays in your browser (localStorage), with no accounts and no tracking. Educational well-being content only: it does not diagnose and does not replace therapy or professional care. If you are in crisis, seek professional or emergency help.

## Development
Crystal is the primary language: the tested core lives in `src/ara5394.cr` with specs in `spec/ara5394_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
