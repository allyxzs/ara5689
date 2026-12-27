# Curador de Preparación para Tormentas e Inundaciones · ARA 5689

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara5689/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5689/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Curador de Preparación para Tormentas e Inundaciones logo">

**Curador de preparación para tormentas e inundaciones con selección comentada, criterios, rankings personales y recomendaciones locales.** Crystal, local-first, trilingual (EN/PT/ES).

## Qué hace

Curador de preparación para tormentas e inundaciones con selección comentada, criterios, rankings personales y recomendaciones locales. La demo es offline y determinista: misma entrada, misma salida, siempre.

- Clasifica por la casa que realmente tienes: tus cuartos, rutinas y notas en este dispositivo vencen a cualquier lista genérica, y los detalles de salud quedan privados.
- La preparación para tormentas se decide en un día calmado: qué cuarto es el más seguro, qué va en la mochila de emergencia y la ruta a terreno alto conocida antes de que suba el agua.
- El progreso es información, no presión: una semana de seguridad más lenta es un dato para el plan, y ensayar con calma va antes que la prisa por el plazo. En una emergencia, llama primero al número local de emergencia.
- Todo queda en este dispositivo: exporta una copia JSON local bajo tu control; nada sobre tu casa, rutinas, salud o ti se envía a ningún lugar.

![Screenshot](assets/print.png)

## Cómo ejecutarlo

Necesitas [Crystal](https://crystal-lang.org/install/) 1.10+ (sin shards, solo stdlib).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Luego abre <http://127.0.0.1:56890> — EN por defecto, PT/ES en el selector (preferencia guardada).

## Ejemplo real (demo determinista)

Entradas (ver `exemplo/entrada.json`):

- **Elementos por clasificar (pasos de preparación para tormentas)** = `44.0`
- **Ya clasificados** = `11.0`
- **Clasificados por semana** = `2.0`
- **Semanas de curaduría** = `8.0`

Salidas:

- **Falta clasificar**: `33.0`
- **Necesario por semana**: `4.12`
- **Proyección de clasificados**: `27.0`
- **Progreso hasta aquí (%)**: `25.0`

```console
$ ./bin/ara5689 demo
Storm & Flood Preparedness Curator
{"agent": "ara5689", "name": "Storm & Flood Preparedness Curator", "inputs": [44.0, 11.0, 2.0, 8.0], "result": [33.0, 4.12, 27.0, 25.0]}
$ ./bin/ara5689 calculate 44.0 11.0 2.0 8.0 1
```

![Cifra principal por ritmo](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Interfaz web trilingüe |
| `GET /api/health` | `{"ok":true,"agent":"ara5689","port":56890}` |
| `GET /api/demo` | Demo determinista en JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Arquitectura

Programa Crystal único: núcleo de cálculo puro, CLI y `HTTP::Server` de la stdlib ligado solo a `127.0.0.1`. La página trilingüe (EN por defecto, PT, ES, preferencia guardada en `localStorage`) va incrustada en el binario; la misma fórmula corre en el navegador, la CLI y `POST /api/calculate`, y los specs fijan los tres a los mismos números.

## Privacidad

Local y privado: sin cuenta, sin nube, sin telemetría, sin peticiones externas. Tu casa, rutinas y notas nunca salen de esta máquina; exportar e importar son archivos JSON locales bajo tu control.

## Límites honestos

Herramienta educativa y local: sin cuentas, sin rastreo, nada sale de este dispositivo. Enseña solo prevención y preparación y no reemplaza a los servicios de emergencia ni a profesionales calificados. En una emergencia, llama primero al número local de emergencia. La preparación para tormentas se decide en un día calmado: qué cuarto es el más seguro, qué va en la mochila de emergencia y la ruta a terreno alto conocida antes de que suba el agua.

## Pruebas

`make check` ejecuta `crystal tool format --check`, `crystal spec` (matemática del núcleo con caso verificado a mano, factor de ritmo, validación, límites educativos en los tres idiomas, export/import local, página trilingüe, ejemplo de accesibilidad - enlace de salto, foco visible, aria-live, movimiento reducido, texto alternativo - READMEs enlazados, gráfico determinista), la demo, diff del gráfico y build limpio.

## Licencia

MIT © 2026 allyxzs. Parte de la familia ARA (56xx · Seguridad y Primeros Auxilios, educativo).
