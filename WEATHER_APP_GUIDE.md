# WeatherWorld Flutter Guide

This guide explains the app in `lib/main.dart` as if you are new to both Dart and Flutter.

The goal is not just to say what each line does, but to help you understand:

- what a Flutter app is made of
- why the code is split into classes
- what each function is responsible for
- how data moves into the UI

## 1. The Big Picture

Flutter apps are made from **widgets**.

A widget is a small piece of UI, such as:

- text
- a button
- a row
- a card
- a whole screen

You build a Flutter app by combining widgets into a tree.

This app is a static weather app. That means it does **not** fetch live weather data from the internet or a database. Instead, the weather values are written directly in the code.

## 2. The App Flow

Here is the high-level flow of this app:

1. Dart starts in the `main()` function.
2. `main()` calls `runApp(...)`.
3. `runApp(...)` shows the root widget: `WeatherWorldApp`.
4. `WeatherWorldApp` creates a `MaterialApp`.
5. `MaterialApp` opens the home screen: `WeatherHomePage`.
6. `WeatherHomePage` builds the weather layout using smaller widgets.

That is the main Flutter pattern:

- start with `main()`
- load the root widget
- build screens from smaller widgets

## 3. Dart Basics You See in This File

Before the Flutter part, these Dart ideas show up a lot:

### `class`

A class is a blueprint. It groups related code and data together.

Example:

```dart
class WeatherWorldApp extends StatelessWidget
```

This creates a class named `WeatherWorldApp`.

### `const`

`const` means the value is fixed at compile time and does not change.

Example:

```dart
runApp(const WeatherWorldApp());
```

Flutter likes `const` because it helps performance and makes intent clear.

### `final`

`final` means a value is set once and then cannot be reassigned.

Example:

```dart
final String title;
```

In this app, `final` is used in small data classes like `HourlyForecast`.

### `List`

A `List` is an ordered collection of items.

Example:

```dart
static const List<HourlyForecast> hourlyForecast = [...]
```

That means:

- this is a list
- each item inside is an `HourlyForecast`
- the app will use this list to build forecast cards

### `required`

`required` means the value must be passed when creating the object.

Example:

```dart
const HourlyForecast({
  required this.time,
  required this.icon,
  required this.temperature,
});
```

This means you are not allowed to create an `HourlyForecast` without those fields.

### `this.fieldName`

This is a shortcut that says: assign the incoming constructor value to the class field with the same name.

## 4. Imports

At the top of the file:

```dart
import 'package:flutter/material.dart';
```

This imports Flutter's Material library, which gives you common widgets like:

- `MaterialApp`
- `Scaffold`
- `Text`
- `Row`
- `Column`
- `Container`
- `Icon`

Without this import, the app would not know what those widgets are.

## 5. `main()`

```dart
void main() {
  runApp(const WeatherWorldApp());
}
```

### What it is

`main()` is the starting point of every Dart app.

### What it does here

It tells Flutter to start the app and place `WeatherWorldApp` on the screen.

### Why it matters

Nothing in the UI appears until `runApp(...)` is called.

## 6. `WeatherWorldApp`

```dart
class WeatherWorldApp extends StatelessWidget
```

### What this class is

This is the **root widget** of the app.

It extends `StatelessWidget`, which means:

- this widget does not manage changing state
- it just describes UI based on fixed values

### Why this class exists

It sets up the app-wide configuration:

- app title
- theme
- first screen

### Its main function: `build(BuildContext context)`

Every widget has a `build()` method. This method returns the UI that Flutter should draw.

For `WeatherWorldApp`, the `build()` method returns:

```dart
MaterialApp(...)
```

### What `MaterialApp` does

`MaterialApp` is a top-level widget that sets up a Material Design app.

In this app, it is used for:

- `debugShowCheckedModeBanner: false`
  Hides the red debug label in the corner.
- `title: 'WeatherWorld'`
  Gives the app a title.
- `theme: ThemeData(...)`
  Defines colors and app styling.
- `home: const WeatherHomePage()`
  Says which screen opens first.

## 7. The Theme

Inside `WeatherWorldApp.build()`:

```dart
theme: ThemeData(
  colorScheme: ColorScheme.fromSeed(...),
  scaffoldBackgroundColor: const Color(0xFFF3F7FB),
  useMaterial3: true,
)
```

### What this does

This configures the visual style of the app.

### Important pieces

#### `ThemeData`

This stores theme settings for the whole app.

#### `ColorScheme.fromSeed(...)`

This creates a coordinated set of colors from one starting color.

In this case, the seed color is a light blue.

#### `scaffoldBackgroundColor`

This sets the default background color for pages built with `Scaffold`.

#### `useMaterial3: true`

This enables the newer Material 3 design system.

## 8. `WeatherHomePage`

```dart
class WeatherHomePage extends StatelessWidget
```

### What this class is

This is the main screen the user sees.

It is also a `StatelessWidget` because the weather is static for now.

If later you fetch live weather or change the city dynamically, this might become stateful or use another state management approach.

### What lives inside this class

It contains:

- the hourly weather list
- the weekly weather list
- the highlights list
- the screen layout in its `build()` method

## 9. Static Weather Data

Inside `WeatherHomePage`, there are 3 lists:

### `hourlyForecast`

```dart
static const List<HourlyForecast> hourlyForecast = [...]
```

This stores the small forecast cards for the next few hours.

Each item has:

- time
- icon
- temperature

### `weeklyForecast`

```dart
static const List<DailyForecast> weeklyForecast = [...]
```

This stores the 5-day forecast rows.

Each item has:

- day
- icon
- high temperature
- low temperature

### `highlights`

```dart
static const List<WeatherHighlight> highlights = [...]
```

This stores the cards like humidity, wind, rain chance, and UV index.

### Why `static const` is used

- `const` means the data is fixed
- `static` means the list belongs to the class itself, not to one instance of the widget

For a static demo app, this is a clean choice.

## 10. `WeatherHomePage.build()`

This is the most important function in the file because it creates the whole weather screen.

It starts with:

```dart
final textTheme = Theme.of(context).textTheme;
```

### What this means

This grabs the app's text styles from the current theme so they can be reused.

`context` tells Flutter where this widget is in the widget tree.

## 11. `Scaffold`

```dart
return Scaffold(
  body: ...
);
```

### What `Scaffold` is

`Scaffold` is a standard page layout widget in Flutter.

It gives structure to a screen. Many apps use it for:

- app bars
- body content
- bottom bars
- floating buttons

In this app, only the `body` is used.

## 12. Background Container

Inside the `body`, the app uses:

```dart
Container(
  decoration: const BoxDecoration(
    gradient: LinearGradient(...)
  ),
)
```

### What `Container` does

`Container` is a very common widget used for:

- spacing
- size
- background color
- borders
- decoration
- padding

### What `BoxDecoration` does

It adds styling to the container.

Here it is used to create a vertical background gradient.

### What `LinearGradient` does

It blends colors smoothly from one point to another.

In this app, it fades from a stronger blue at the top to a very light background at the bottom.

## 13. `SafeArea`

```dart
SafeArea(
  child: ...
)
```

### What it does

It keeps the UI away from device notches, status bars, and system UI areas.

Without it, some content could sit too close to the top edge on phones.

## 14. `SingleChildScrollView`

```dart
SingleChildScrollView(
  padding: const EdgeInsets.all(20),
  child: ...
)
```

### What it does

It allows the whole page to scroll vertically if the content becomes taller than the screen.

### `EdgeInsets.all(20)`

This adds 20 pixels of padding on all sides.

## 15. `Column`

```dart
Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [...]
)
```

### What it does

`Column` places its children vertically.

This is one of Flutter's most common layout widgets.

### `crossAxisAlignment: CrossAxisAlignment.start`

This aligns the children to the start of the horizontal axis, which means left-aligned in this layout.

## 16. Header Row

The first section of the column is a `Row`.

```dart
Row(
  children: [...]
)
```

### What `Row` does

`Row` places widgets horizontally.

### What is inside this row

- a `Column` on the left for the app title and city
- a `Spacer()` in the middle
- a notification icon container on the right

### `Spacer()`

`Spacer()` takes up the remaining horizontal space.

That pushes the notification icon to the far right.

## 17. Current Weather Card

The large blue card is another `Container`.

### What it contains

- a weather icon
- the current temperature
- the condition text
- a short "feels like / high / low" line

### Why it is a separate container

Because it needs its own:

- background color
- rounded corners
- padding
- shadow

### `BoxShadow`

This gives the card a soft shadow so it looks lifted from the background.

## 18. `_SectionTitle`

```dart
class _SectionTitle extends StatelessWidget
```

### What this class is for

This is a reusable widget for section headers like:

- `Today`
- `Highlights`
- `5-Day Forecast`

### Why the name starts with `_`

In Dart, a name starting with `_` is private to the file.

That means `_SectionTitle` is intended for use only inside `main.dart`.

### Why create this widget

Instead of repeating the same title row code multiple times, the code puts it in one reusable widget.

That keeps the screen cleaner and easier to read.

### Constructor

```dart
const _SectionTitle({
  required this.title,
  this.actionLabel,
});
```

This means:

- `title` must be provided
- `actionLabel` is optional

### `build()` behavior

It creates a `Row` with:

- the title on the left
- optional small text on the right

Example use:

```dart
_SectionTitle(
  title: 'Today',
  actionLabel: 'Updated 11:45 AM',
)
```

## 19. Hourly Forecast List

This section uses:

```dart
SizedBox(
  height: 120,
  child: ListView.separated(...)
)
```

### Why `SizedBox` is used

It gives the horizontal list a fixed height.

### What `ListView.separated` does

It builds a scrollable list and also inserts spacing between items.

In this app:

- the list scrolls horizontally
- `itemCount` comes from `hourlyForecast.length`
- each item becomes an `_HourlyForecastCard`
- `separatorBuilder` adds a small gap between cards

### Why this is useful

The UI is generated from data, not hard-coded card by card.

That is a core Flutter idea:

- keep data in a list
- map the list into widgets

## 20. `_HourlyForecastCard`

```dart
class _HourlyForecastCard extends StatelessWidget
```

### What it is for

This is the small card for one hourly forecast item.

### What data it receives

```dart
final HourlyForecast item;
```

It expects one `HourlyForecast` object.

### Constructor

```dart
const _HourlyForecastCard({required this.item});
```

That means you must pass an `item` when creating this widget.

### `build()` behavior

It creates a small rounded card with:

- time
- icon
- temperature

Example use:

```dart
return _HourlyForecastCard(item: item);
```

## 21. Highlights Grid

The highlights section uses:

```dart
GridView.builder(...)
```

### What it does

It creates a grid of cards from the `highlights` list.

### Important settings

- `shrinkWrap: true`
  Makes the grid take only the space it needs.
- `physics: const NeverScrollableScrollPhysics()`
  Disables separate scrolling for the grid because the whole page already scrolls.
- `crossAxisCount: 2`
  Shows 2 cards per row.

### Why `builder` is useful

It creates each grid item from the data list instead of manually writing each card.

## 22. `_HighlightCard`

```dart
class _HighlightCard extends StatelessWidget
```

### What it is for

This renders one highlight card such as humidity or wind.

### What data it receives

It takes one `WeatherHighlight` object.

### What `build()` creates

- an icon
- the highlight title
- the main value
- a short subtitle

This is another reusable widget pattern:

- one data object
- one display widget

## 23. 5-Day Forecast Section

The bottom section uses:

```dart
Column(
  children: weeklyForecast
      .map((item) => _DailyForecastRow(item: item))
      .toList(),
)
```

### What this means

For every item in `weeklyForecast`, create one `_DailyForecastRow`.

### `map(...)`

`map(...)` transforms each item in a list into something else.

Here:

- input: `DailyForecast`
- output: `_DailyForecastRow`

### `toList()`

After using `map(...)`, Flutter needs a real list of widgets, so `toList()` converts the result into a list.

## 24. `_DailyForecastRow`

```dart
class _DailyForecastRow extends StatelessWidget
```

### What it is for

This renders one row in the 5-day forecast.

### What data it receives

It takes one `DailyForecast` object.

### What it builds

- day name
- weather icon
- a visual temperature bar
- high and low temperature text

### The visual bar

This part:

```dart
FractionallySizedBox(
  widthFactor: (int.parse(item.high) - int.parse(item.low)) / 20,
)
```

creates a bar with width based on the difference between the high and low temperatures.

### What `int.parse(...)` does

`item.high` and `item.low` are strings like `'33'`.

`int.parse(...)` converts those strings into integers so math can be done with them.

### Why this was needed

Strings are text.

To subtract values, Dart needs numbers.

## 25. Data Classes

At the bottom of the file are 3 simple classes:

- `HourlyForecast`
- `DailyForecast`
- `WeatherHighlight`

These are not UI widgets. They are **data models**.

Their job is to hold information.

## 26. `HourlyForecast`

```dart
class HourlyForecast {
  const HourlyForecast({
    required this.time,
    required this.icon,
    required this.temperature,
  });

  final String time;
  final IconData icon;
  final String temperature;
}
```

### What this class does

It stores the data for one hourly weather card.

### Why it helps

Instead of passing random separate values around, the app groups related weather data into one object.

That makes the code easier to read and reuse.

## 27. `DailyForecast`

This stores the data for one 5-day forecast row.

Fields:

- `day`
- `icon`
- `high`
- `low`

## 28. `WeatherHighlight`

This stores the data for one highlight card.

Fields:

- `title`
- `value`
- `subtitle`
- `icon`

## 29. How Flutter Uses `build()`

This is one of the most important ideas in Flutter.

The `build()` method does not manually draw pixels.

Instead, it describes what the UI should look like right now.

Flutter reads that widget tree and renders it on screen.

So when you see:

```dart
Widget build(BuildContext context) {
  return Scaffold(...);
}
```

you should think:

"This function describes the screen."

## 30. A Simple Mental Model

Here is a simple way to think about the file:

- `main()` starts the app
- `WeatherWorldApp` sets up the app shell and theme
- `WeatherHomePage` describes the whole weather screen
- `_SectionTitle`, `_HourlyForecastCard`, `_HighlightCard`, and `_DailyForecastRow` are smaller reusable UI pieces
- `HourlyForecast`, `DailyForecast`, and `WeatherHighlight` are data containers

That is a very common Flutter structure:

- one app widget
- one screen widget
- a few reusable child widgets
- a few data classes

## 31. Why Flutter Code Feels Strange at First

If you are new to Flutter, it can feel confusing because:

- the UI is written in code, not in a separate design file
- widgets are deeply nested
- `build()` returns other widgets which return more widgets
- small reusable classes are used a lot

That is normal.

The key is to read Flutter code from the outside in:

1. Find the root widget.
2. Find the screen widget.
3. Look at the main layout widgets: `Scaffold`, `Column`, `Row`, `Container`.
4. Then look at the smaller reusable widgets.
5. Finally look at the data models.

## 32. How You Would Change This App

Here are some examples of what you can edit now:

### Change the city name

Inside `WeatherHomePage.build()`:

```dart
'Lahore, Pakistan'
```

### Change the main temperature

Inside the large current weather card:

```dart
'32'
```

### Change hourly forecast items

Inside:

```dart
static const List<HourlyForecast> hourlyForecast = [...]
```

### Change the 5-day forecast

Inside:

```dart
static const List<DailyForecast> weeklyForecast = [...]
```

### Change the highlight cards

Inside:

```dart
static const List<WeatherHighlight> highlights = [...]
```

## 33. What To Learn Next

To get comfortable with Flutter, focus on these topics next:

1. `StatelessWidget` vs `StatefulWidget`
2. `build()` and the widget tree
3. layout widgets like `Row`, `Column`, `Expanded`, `Container`, and `Padding`
4. lists and mapping data into widgets
5. simple user input like buttons and text fields

## 34. Short Summary

This app works because:

- Dart starts in `main()`
- Flutter loads `WeatherWorldApp`
- `WeatherWorldApp` creates a `MaterialApp`
- `WeatherHomePage` builds the weather screen
- reusable widgets keep the code organized
- simple data classes store the static weather info

If you want, the next good step is to have me rewrite `lib/main.dart` with beginner comments directly inside the code, so you can learn from the file while reading it in your editor.
