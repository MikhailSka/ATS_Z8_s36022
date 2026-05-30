# Swag Labs — Bug Report (problem_user / error_user)

Same suite (`tests/swaglabs.robot`), only `--variable USER:` changes between runs.
Baseline **standard_user: 10/10 passed**. The defects below were observed on the two
problematic accounts.

| Run | Result |
|-----|--------|
| standard_user | 10 passed, 0 failed |
| problem_user  | 5 passed, **5 failed** |
| error_user    | 6 passed, **4 failed** |

## problem_user — 5 failures

| Test | Assertion / error | Bug |
|------|-------------------|-----|
| Product Detail Price Matches List Price | `Text 'Sauce Labs Fleece Jacket' should be 'Sauce Labs Backpack'` | Product links are mis-wired — clicking a product opens a **different** item, so the detail page doesn't match the one selected on the list. |
| Add Multiple Products To Cart | `Text '2' should be '3'` | One product's **"Add to cart" button doesn't register** — adding three products only puts two in the cart. |
| Remove Product From Inventory Page | `Element count for .shopping_cart_badge is '1' should be '0'` | The **Remove** toggle on the inventory page doesn't remove the item; the cart badge stays at 1. |
| Complete Checkout Flow | `TimeoutError: locator.click: Timeout 10000ms exceeded` | A control in the checkout flow is **unclickable**, so the purchase can't be completed. |
| Sort Products By Price Low To High | `[29.99, 9.99, 15.99, 49.99, 7.99, 15.99] != [7.99, 9.99, 15.99, 15.99, 29.99, 49.99]` | The **price sort doesn't reorder** the products — order is unchanged after selecting "low to high". |

Passed on problem_user: Login, Inventory listing, Add Single Product, Remove From Cart, Logout.

## error_user — 4 failures

| Test | Assertion / error | Bug |
|------|-------------------|-----|
| Add Multiple Products To Cart | `Text '2' should be '3'` | One **"Add to cart" button fails** — only two of three products are added. |
| Remove Product From Inventory Page | `Element count for .shopping_cart_badge is '1' should be '0'` | **Remove** on the inventory page doesn't clear the item; the badge stays at 1. |
| Complete Checkout Flow | `TimeoutError: locator.elementHandle: Timeout 10000ms exceeded` | A checkout-step element never becomes available, so the **order can't be finished**. |
| Sort Products By Price Low To High | `[29.99, 9.99, 15.99, 49.99, 7.99, 15.99] != [7.99, 9.99, 15.99, 15.99, 29.99, 49.99]` | **Sorting by price doesn't reorder** the list. |

Passed on error_user: Login, Inventory listing, Product Detail price, Add Single Product,
Remove From Cart, Logout. (Notably the product-detail link works here, unlike problem_user.)

## How to reproduce

```bash
robot --variable USER:standard_user --outputdir results/standard tests/swaglabs.robot
robot --variable USER:problem_user  --outputdir results/problem  tests/swaglabs.robot
robot --variable USER:error_user    --outputdir results/error    tests/swaglabs.robot
```

Each run writes a `report.html` / `log.html` with full per-step detail and screenshots.
