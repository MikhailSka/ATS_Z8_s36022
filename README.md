# ATS Lab 8 — Acceptance Test Automation (BDD)

**Student:** s36022 · **Course:** Automatyzacja Testów (ATS), PJATK

This lab has two parts, each in its own folder.

## 8.1 — Cucumber (Java / Maven)

BDD with Cucumber + JUnit 5 on the JUnit Platform. Two programs:

| Folder | Task | Scenarios |
|--------|------|-----------|
| [`calculator/`](calculator) | Zadanie 1 — calculator: add / subtract / multiply / divide (+ divide-by-zero) | 18 |
| [`task-manager/`](task-manager) | Zadanie 2 — console task manager (`Task` + `TaskManager`) | 5 |

Each project ships a Maven wrapper, so no global Maven install is required:

```bash
cd calculator      && ./mvnw test     # Windows: mvnw.cmd test  → 18 passed
cd ../task-manager && ./mvnw test     # Windows: mvnw.cmd test  →  5 passed
```

## 8.2 — Robot Framework (Python / Browser library)

| Folder | Task |
|--------|------|
| [`robotframework-swaglabs/`](robotframework-swaglabs) | UI tests for the Swag Labs demo store (https://www.saucedemo.com), parametric user |

```bash
cd robotframework-swaglabs
pip install -r requirements.txt
rfbrowser init
robot --variable USER:standard_user tests/swaglabs.robot   # 10 passed
```

Findings from the additional `problem_user` / `error_user` runs are documented in
[`robotframework-swaglabs/BUGS.md`](robotframework-swaglabs/BUGS.md).

## Results

| Part | Project | Result |
|------|---------|--------|
| 8.1 | calculator | 18 / 18 passed |
| 8.1 | task-manager | 5 / 5 passed |
| 8.2 | swaglabs — standard_user | 10 / 10 passed |
| 8.2 | swaglabs — problem_user | 5 passed, 5 failed (bugs) |
| 8.2 | swaglabs — error_user | 6 passed, 4 failed (bugs) |
