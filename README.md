# Expense Tracker

**A Flutter app for recording daily spending in Pakistani rupees, with data kept on the device.**

The app shows the name *Kharcha*, Urdu for "expense", on some screens. It covers the everyday loop of noting what was spent, on what and when, without an account or a connection.

**Status:** in progress. Recording and editing expenses works during a session. Several screens are interface only, as listed below.

**Stack:** Flutter · Dart · GetStorage · `intl` · `flutter_svg` · `flutter_screenutil`

## What works today

| Area | State |
|---|---|
| Add an expense: amount, name, category, date | Working |
| View, edit and delete an expense | Working |
| Six categories with icons and colours | Working |
| Local storage | Partial: data is written only when an expense is deleted from Home |
| Expenses tab: search, month switcher, daily totals | Logic works, but on sample data |
| Home spending card | Interface only, fixed figures |
| Monthly budget, categories, settings | Interface only |
| Login and sign-up | Interface only; no account is checked |
| Summary tab | Placeholder |

## Interface design

These are the Figma designs the app is built from, not screenshots of the running app. The figures are sample data, and the built screens can differ. For example, the amount is typed into a text field, not on the keypad shown.

<table>
<tr>
<td align="center" valign="top"><img src="docs/design/home.jpg" alt="Design: Home with monthly spending" width="200"><br><em>Home with monthly spending</em></td>
<td align="center" valign="top"><img src="docs/design/add-expense.jpg" alt="Design: Add expense" width="200"><br><em>Add expense</em></td>
<td align="center" valign="top"><img src="docs/design/expenses.jpg" alt="Design: Expenses grouped by day" width="200"><br><em>Expenses grouped by day</em></td>
</tr>
<tr>
<td align="center" valign="top"><img src="docs/design/expense-detail.jpg" alt="Design: Expense detail" width="200"><br><em>Expense detail</em></td>
<td align="center" valign="top"><img src="docs/design/budget.jpg" alt="Design: Monthly budget" width="200"><br><em>Monthly budget</em></td>
</tr>
</table>

## Architecture

```mermaid
flowchart LR
    A["Add expense"] --> L["listOfExpenses in memory"]
    H["Home"] --> D["Expense detail"]
    D --> E["Edit sheet"]
    E --> L
    L --> H
    H -->|"after a delete"| S["saveExpense()"]
    S --> G[("GetStorage: JSON")]
    G -->|"on launch"| L
```

State is handled with `setState` and one shared list in `utils/global.dart`. Expenses convert to and from JSON through `ExpenseModel`. Screens hand results back through `Navigator.pop`, so the edit sheet returns an updated expense and does not change storage itself.

## Implementation notes

**Expenses are grouped by day with a map.** The Expenses tab filters by month, category and search text, sorts by date, then groups into days, each with its own total.

**Tabs are rebuilt through a getter.** Keeping the tab widgets in a field meant Flutter reused them and the Home list did not refresh. Creating them on each build solved it, and the reason is recorded in a comment. Shared state management would be the cleaner answer.

**Colours are stored as integers**, since a Flutter `Color` cannot be written to JSON directly.

## Setup

**You need:** a Flutter SDK that provides Dart 3.12.2 or later.

```bash
git clone https://github.com/LaraibBashir/expense-tracker.git
cd expense-tracker
flutter pub get
flutter run
```

Any input is accepted on the login screen. Two imports spell the `utils` folder as `Utils`. Windows accepts this, but on Linux, or a case-sensitive disk, change them to lower case.

## Known limitations

- New and edited expenses are lost if the app closes before a deletion triggers a save.
- The Home list is drawn twice when it contains expenses.
- Every item on Home is labelled "Food", whatever its category.
- The note typed on the Add screen is not saved.
- Cancelling the category picker, or typing an amount that is not a number, raises an error.
- There are no useful automated tests. `test/widget_test.dart` is still the default Flutter counter test and will fail.

## Next steps

1. Save after every add and edit.
2. Connect the Expenses tab, Home card and budget to the stored list.
3. Move the shared list into a controller so all screens update together.
4. Build the summary screen from real data.
5. Unit-test the filtering, grouping and JSON conversion.

## Author

**Laraib Bashir**, Software Engineering student, Sir Syed University of Engineering & Technology, Karachi. Built from October 2026.
