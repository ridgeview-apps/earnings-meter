# Decisions

Why the app works the way it does, grouped by area. Code comments only cover tricks, external quirks and contracts, so product and design reasons live here.

## Earnings calculation

- **Business days:** a year has 261 business days (365 when the meter runs at weekends). Public holidays and leap years are ignored: supporting them adds complexity the app doesn't need.
