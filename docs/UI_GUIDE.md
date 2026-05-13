# ThinkWeather UI Guide

## Product Feel

ThinkWeather should feel calm, clear, and decisive.

It should not look like:

- a generic map shell
- a crowded data wall
- a flashy weather toy
- an ad-first consumer app

## Design Principles

1. conclusion first
2. weather information before decorative chrome
3. route risk must be understandable in seconds
4. visual layers should support comprehension, not distract
5. maps are the canvas, weather is the meaning

## Page Priorities

### Weather Home

The first screen should answer:

- what is happening now
- will it rain soon
- is there an alert
- what layer am I looking at

### City Weather Detail

The first screen should answer:

- current condition
- near-term change
- whether going out is easy or risky

### Route Weather

The first screen should answer:

- how long the route takes
- the main weather risk
- when that risk happens
- whether another route is safer

## Visual Direction

- bright daylight palette as the default baseline
- weather state can shift color semantics, but the app should remain readable
- strong hierarchy between summary, timeline, and map layers
- avoid purple-heavy default palettes
- avoid noisy neumorphism or glass-only styling

## Theme Tokens

Theme values should be tokenized, not hardcoded in pages:

- page backgrounds
- card surfaces
- weather severity colors
- text hierarchy
- map overlay accents
- spacing and radii

## Content Rules

- prefer short weather conclusions over raw metric walls
- show exact time when useful
- explain route risk in natural language
- if data is uncertain, say so clearly

## Empty and Error States

- no silent blank screens
- every page must explain whether data is loading, empty, or failed
- route weather failure should preserve the route query context
