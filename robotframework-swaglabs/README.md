# Lab 8.2 — Swag Labs (Robot Framework)

UI test suite for the Swag Labs demo store (https://www.saucedemo.com) written with
**Robot Framework** + the **Browser (Playwright)** library.

> Part of **ATS Lab 8** (see the [repo root README](../README.md)). The deliverable is
> the single file [`tests/swaglabs.robot`](tests/swaglabs.robot); the bugs found on
> `problem_user` / `error_user` are documented in [`BUGS.md`](BUGS.md).

## Setup (once)

```bash
pip install -r requirements.txt
rfbrowser init          # downloads the Playwright browsers (large, one-time)
```

VS Code extensions: **RoboCode** and **Even Better TOML**.

## Run

Develop against `standard_user` (all tests should pass):

```bash
robot --variable USER:standard_user tests/swaglabs.robot
```

Then run once on each problematic user (some tests are expected to fail — that is the
point; capture the failures for the PDF):

```bash
robot --variable USER:problem_user tests/swaglabs.robot
robot --variable USER:error_user   tests/swaglabs.robot
```

Each run produces `report.html` / `log.html` — good sources for the PDF screenshots.
Add `--variable HEADLESS:False` to watch the browser, or `--outputdir results` to keep
runs separate.

## What is covered

| Test | Store function |
|------|----------------|
| Login Lands On Inventory Page | login |
| Inventory Lists All Products | product listing |
| Product Detail Price Matches List Price | product detail vs list price |
| Add Single Product To Cart | add to cart |
| Add Multiple Products To Cart | add multiple |
| Remove Product From Cart | remove (from cart) |
| Remove Product From Inventory Page | remove (from inventory) |
| Complete Checkout Flow | checkout / place order |
| Sort Products By Price Low To High | sorting |
| Logout Returns To Login Page | logout / session |

Login is a reusable `Log In As` keyword run before every test (via `Test Setup`), and a
fresh browser **context per test** avoids the session-persistence quirk the brief warns
about. The user is parametric (`${USER}`), so the same file runs on any account.

See [`BUGS.md`](BUGS.md) for the bug report from the `problem_user` / `error_user` runs.
