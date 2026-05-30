# Lab 8.2 — Swag Labs (Robot Framework)

UI test suite for the Swag Labs demo store (https://www.saucedemo.com), written with
Robot Framework and the Browser (Playwright) library. The account under test is
parametric via `${USER}` — `standard_user`, `problem_user` or `error_user`.

The deliverable is [`tests/swaglabs.robot`](tests/swaglabs.robot). The defects observed on
`problem_user` / `error_user` are recorded in [`BUGS.md`](BUGS.md).

## Running

```bash
pip install -r requirements.txt
rfbrowser init
robot --variable USER:standard_user tests/swaglabs.robot
```

## Coverage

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
| Logout Returns To Login Page | logout |

Login is a reusable `Log In As` keyword run before every test (`Test Setup`), and a fresh
browser context per test keeps each account's session isolated.
