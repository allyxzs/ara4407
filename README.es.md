# 🚀 ARA 4407 · Cronista · Ciencia ficción literaria

[![CI](https://github.com/allyxzs/ara4407/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4407/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara4407/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara4407/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara4407/)

## Acerca de
Agente local-first y trilingüe para **Ciencia ficción literaria** en el rol de **Cronista**. Conduce el día: guion, bienvenida y plan B.

- 🚀 Construcción de mundo
- 🚀 Glosario tech
- 🚀 Notas de línea temporal
- 🚀 Seguir secuelas

## Captura
![ARA 4407 screenshot](docs/screenshot.png)

## Demostración
![ARA 4407 demo](docs/demo.gif)

## Cómo usar
Abre la página en vivo, elige English, Português o Español (la elección se guarda) y usa las herramientas de la página. Tus entradas se guardan automáticamente en este navegador.

## Privacidad y límites
Todo funciona localmente: los datos quedan en tu navegador (localStorage), sin cuentas y sin rastreo. Herramienta educativa: no reproduce textos protegidos más allá de citas breves que tú mismo añadas.

## Desarrollo
Crystal is the primary language: the tested core lives in `src/ara4407.cr` with specs in `spec/ara4407_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
