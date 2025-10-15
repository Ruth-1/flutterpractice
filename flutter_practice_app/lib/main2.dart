// // ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

// import 'package:english_words/english_words.dart'; // Import the package for generating random English word pairs.
// import 'package:flutter/material.dart'; // Import the core Flutter Material Design package.
// import 'package:provider/provider.dart'; // Import the provider package for state management.

// /// The entry point of the Flutter application.
// void main() {
//   runApp(
//     MyApp(),
//   ); // Runs the MyApp widget, which is the root of our application.
// }

// /// MyApp is a StatelessWidget, meaning its properties don't change over time.
// /// It sets up the application's root, including the theme and state management.
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     // ChangeNotifierProvider makes an instance of MyAppState available to all its descendants.
//     // This is how we manage and share the application's state (like favorite words).
//     return ChangeNotifierProvider(
//       create: (context) =>
//           MyAppState(), // Create an instance of our state model, MyAppState.
//       builder: (context, child) => MaterialApp(
//         title:
//             'Namer App', // The title of the application, shown in the task switcher.
//         theme: ThemeData(
//           // Define the overall theme for the application.
//           useMaterial3: true, // Opt-in to Material Design 3 features.
//           colorScheme: ColorScheme.fromSeed(
//             seedColor: Colors.deepOrange,
//           ), // Generate a color scheme based on a seed color.
//         ),
//         home: MyHomePage(), // Set MyHomePage as the initial screen of the app.
//       ),
//     );
//   }
// }

// /// MyAppState is a ChangeNotifier, which means it can notify its listeners
// /// (widgets) when its internal state changes. This is our application's data model.
// class MyAppState extends ChangeNotifier {
//   var current =
//       WordPair.random(); // Stores the currently displayed random word pair.
//   var history =
//       <WordPair>[]; // A list to store the history of generated word pairs.

//   GlobalKey?
//   historyListKey; // A GlobalKey to access the state of the AnimatedList in HistoryListView.

//   /// Generates the next random word pair and adds the current one to history.
//   void getNext() {
//     history.insert(
//       0,
//       current,
//     ); // Add the current word pair to the beginning of the history list.
//     // Access the AnimatedListState using the GlobalKey and insert a new item at index 0.
//     var animatedList = historyListKey?.currentState as AnimatedListState?;
//     animatedList?.insertItem(0);
//     current = WordPair.random(); // Generate a new random word pair.
//     notifyListeners(); // Notify all listening widgets that the state has changed, triggering a rebuild.
//   }

//   var favorites =
//       <WordPair>[]; // A list to store the user's favorite word pairs.

//   /// Toggles the given word pair (or the current one if none is specified)
//   /// between favorite and non-favorite.
//   void toggleFavorite([WordPair? pair]) {
//     pair = pair ?? current; // If 'pair' is null, use the 'current' word pair.
//     if (favorites.contains(pair)) {
//       favorites.remove(pair); // If it's already a favorite, remove it.
//     } else {
//       favorites.add(pair); // Otherwise, add it to favorites.
//     }
//     notifyListeners(); // Notify listeners of the state change.
//   }

//   /// Removes a specific word pair from the favorites list.
//   void removeFavorite(WordPair pair) {
//     favorites.remove(pair); // Remove the specified pair from favorites.
//     notifyListeners(); // Notify listeners of the state change.
//   }
// }

// /// MyHomePage is a StatefulWidget, meaning its state can change over time.
// /// It manages the main navigation (GeneratorPage and FavoritesPage).
// class MyHomePage extends StatefulWidget {
//   @override
//   State<MyHomePage> createState() => _MyHomePageState(); // Create the mutable state for this widget.
// }

// /// The state class for MyHomePage.
// class _MyHomePageState extends State<MyHomePage> {
//   var selectedIndex =
//       0; // Keeps track of the currently selected navigation item (0 for Home, 1 for Favorites).

//   @override
//   Widget build(BuildContext context) {
//     var colorScheme = Theme.of(
//       context,
//     ).colorScheme; // Access the current theme's color scheme.

//     Widget page; // A variable to hold the widget for the selected page.
//     switch (selectedIndex) {
//       // Determine which page to display based on selectedIndex.
//       case 0:
//         page = GeneratorPage(); // Display the word pair generator page.
//         break;
//       case 1:
//         page = FavoritesPage(); // Display the favorites page.
//         break;
//       default:
//         throw UnimplementedError(
//           'no widget for $selectedIndex',
//         ); // Handle unexpected selectedIndex values.
//     }

//     // The container for the current page, with its background color
//     // and a subtle animation when switching between pages.
//     var mainArea = ColoredBox(
//       color: colorScheme
//           .surfaceVariant, // Set the background color for the main content area.
//       child: AnimatedSwitcher(
//         duration: Duration(
//           milliseconds: 200,
//         ), // Duration of the page transition animation.
//         child: page, // The actual page widget to display.
//       ),
//     );

//     return Scaffold(
//       // Scaffold provides a basic Material Design visual structure.
//       body: LayoutBuilder(
//         // LayoutBuilder allows us to build a UI that adapts to the available screen size.
//         builder: (context, constraints) {
//           if (constraints.maxWidth < 450) {
//             // If the screen is narrow (e.g., a phone), use a Column with BottomNavigationBar.
//             return Column(
//               children: [
//                 Expanded(
//                   child: mainArea,
//                 ), // The main content area takes up most of the vertical space.
//                 SafeArea(
//                   // Ensures content is not obscured by system UI (e.g., notches).
//                   child: BottomNavigationBar(
//                     // Navigation bar at the bottom of the screen.
//                     items: [
//                       BottomNavigationBarItem(
//                         icon: Icon(Icons.home), // Home icon.
//                         label: 'Home', // Label for the home item.
//                       ),
//                       BottomNavigationBarItem(
//                         icon: Icon(Icons.favorite), // Favorite icon.
//                         label: 'Favorites', // Label for the favorites item.
//                       ),
//                     ],
//                     currentIndex:
//                         selectedIndex, // Highlight the currently selected item.
//                     onTap: (value) {
//                       // Callback when a navigation item is tapped.
//                       setState(() {
//                         // Update the state to rebuild the UI with the new page.
//                         selectedIndex = value; // Set the selected index.
//                       });
//                     },
//                   ),
//                 ),
//               ],
//             );
//           } else {
//             // If the screen is wide (e.g., a tablet or desktop), use a Row with NavigationRail.
//             return Row(
//               children: [
//                 SafeArea(
//                   child: NavigationRail(
//                     // Navigation bar on the side of the screen.
//                     extended:
//                         constraints.maxWidth >=
//                         600, // Extend labels if enough space.
//                     destinations: [
//                       NavigationRailDestination(
//                         icon: Icon(Icons.home),
//                         label: Text('Home'),
//                       ),
//                       NavigationRailDestination(
//                         icon: Icon(Icons.favorite),
//                         label: Text('Favorites'),
//                       ),
//                     ],
//                     selectedIndex: selectedIndex,
//                     onDestinationSelected: (value) {
//                       setState(() {
//                         selectedIndex = value;
//                       });
//                     },
//                   ),
//                 ),
//                 Expanded(
//                   child: mainArea,
//                 ), // The main content area takes up the remaining horizontal space.
//               ],
//             );
//           }
//         },
//       ),
//     );
//   }
// }

// /// GeneratorPage displays the current word pair and provides actions to generate
// /// a new one or add/remove the current one from favorites.
// class GeneratorPage extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     // Watch MyAppState for changes. This widget will rebuild when MyAppState notifies listeners.
//     var appState = context.watch<MyAppState>();
//     var pair =
//         appState.current; // Get the current word pair from the app state.

//     IconData
//     icon; // Variable to hold the appropriate icon for the favorite button.
//     if (appState.favorites.contains(pair)) {
//       icon = Icons.favorite; // If it's a favorite, show a filled heart icon.
//     } else {
//       icon = Icons.favorite_border; // Otherwise, show an outlined heart icon.
//     }

//     return Center(
//       // Center the content horizontally and vertically.
//       child: Column(
//         // Arrange children in a vertical column.
//         mainAxisAlignment: MainAxisAlignment
//             .center, // Center children vertically within the column.
//         children: [
//           Expanded(
//             flex: 3,
//             child: HistoryListView(),
//           ), // Displays the history of generated words, takes more vertical space.
//           SizedBox(height: 10), // Add some vertical spacing.
//           BigCard(pair: pair), // Display the current word pair in a large card.
//           SizedBox(height: 10), // Add some vertical spacing.
//           Row(
//             // Arrange buttons in a horizontal row.
//             mainAxisSize:
//                 MainAxisSize.min, // Make the row only as wide as its children.
//             children: [
//               ElevatedButton.icon(
//                 // A button with an icon and text.
//                 onPressed: () {
//                   // Callback when the button is pressed.
//                   appState
//                       .toggleFavorite(); // Toggle the favorite status of the current pair.
//                 },
//                 icon: Icon(
//                   icon,
//                 ), // The icon to display (favorite or favorite_border).
//                 label: Text('Like'), // The text label for the button.
//               ),
//               SizedBox(
//                 width: 10,
//               ), // Add some horizontal spacing between buttons.
//               ElevatedButton(
//                 // A simple elevated button.
//                 onPressed: () {
//                   // Callback when the button is pressed.
//                   appState.getNext(); // Generate the next word pair.
//                 },
//                 child: Text('Next'), // The text label for the button.
//               ),
//             ],
//           ),
//           Spacer(
//             flex: 2,
//           ), // Takes up remaining vertical space, pushing content towards the center.
//         ],
//       ),
//     );
//   }
// }

// /// BigCard displays a single WordPair prominently.
// class BigCard extends StatelessWidget {
//   const BigCard({Key? key, required this.pair})
//     : super(key: key); // Constructor requires a WordPair.

//   final WordPair pair; // The word pair to display.

//   @override
//   Widget build(BuildContext context) {
//     var theme = Theme.of(context); // Access the current theme data.
//     // Define a text style for the word pair, using the displayMedium style from the theme
//     // and setting its color to contrast with the primary color.
//     var style = theme.textTheme.displayMedium!.copyWith(
//       color: theme.colorScheme.onPrimary,
//     );

//     return Card(
//       // A Material Design card to hold the word pair.
//       color: theme
//           .colorScheme
//           .primary, // Set the card's background color to the primary color.
//       child: Padding(
//         padding: const EdgeInsets.all(
//           20,
//         ), // Add padding around the word pair text.
//         child: AnimatedSize(
//           // Animates the size change of its child.
//           duration: Duration(
//             milliseconds: 200,
//           ), // Duration of the size animation.
//           // Make sure that the compound word wraps correctly when the window
//           // is too narrow.
//           child: MergeSemantics(
//             // Merges the semantics of its children, improving accessibility.
//             child: Wrap(
//               // Arranges children in a horizontal line, wrapping to the next line if space runs out.
//               children: [
//                 Text(
//                   pair.first, // Display the first word of the pair.
//                   style: style.copyWith(
//                     fontWeight: FontWeight.w200,
//                   ), // Lighter weight for the first word.
//                 ),
//                 Text(
//                   pair.second, // Display the second word of the pair.
//                   style: style.copyWith(
//                     fontWeight: FontWeight.bold,
//                   ), // Bold weight for the second word.
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// /// FavoritesPage displays a list of all the user's favorite word pairs.
// class FavoritesPage extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     var theme = Theme.of(context); // Access the current theme data.
//     // Watch MyAppState for changes, so this widget rebuilds when favorites change.
//     var appState = context.watch<MyAppState>();

//     if (appState.favorites.isEmpty) {
//       // If there are no favorites, display a message.
//       return Center(
//         child: Text('No favorites yet.'),
//       ); // Center the text "No favorites yet."
//     }

//     return Column(
//       // Arrange children in a vertical column.
//       crossAxisAlignment: CrossAxisAlignment
//           .start, // Align children to the start (left) horizontally.
//       children: [
//         Padding(
//           padding: const EdgeInsets.all(
//             80,
//           ), // Add padding around the descriptive text.
//           child: Text(
//             // Display the number of favorites.
//             'You have '
//             '${appState.favorites.length} favorites:',
//             style:
//                 theme.textTheme.headlineSmall,
//             textAlign: TextAlign.center, // Use a smaller headline style.
//           ),
//         ),
//         Expanded(
//           // The list of favorites takes up the remaining vertical space.
//           // Make better use of wide windows with a grid.
//           child: GridView(
//             // Displays items in a 2D scrollable grid.
//             gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
//               // Defines how the grid items are laid out.
//               maxCrossAxisExtent:
//                   400, // Maximum width of each item in the cross axis.
//               childAspectRatio:
//                   400 / 80, // Aspect ratio of each grid item (width / height).
//             ),
//             children: [
//               // Iterate over the favorites list and create a ListTile for each.
//               for (var pair in appState.favorites)
//                 ListTile(
//                   // A single fixed-height row, typically used in scrolling lists.
//                   leading: IconButton(
//                     // An icon button at the start of the list tile.
//                     icon: Icon(
//                       Icons.delete_outline,
//                       semanticLabel: 'Delete',
//                     ), // Delete icon with an accessibility label.
//                     color: theme
//                         .colorScheme
//                         .primary, // Set the icon color to the primary theme color.
//                     onPressed: () {
//                       // Callback when the delete button is pressed.
//                       appState.removeFavorite(
//                         pair,
//                       ); // Remove the pair from favorites.
//                     },
//                   ),
//                   title: Text(
//                     pair.asLowerCase, // Display the word pair in lowercase.
//                     semanticsLabel:
//                         pair.asPascalCase, // Accessibility label for the text.
//                   ),
//                 ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }

// /// HistoryListView displays a dynamically growing list of previously generated
// /// word pairs, with a fading effect at the top.
// class HistoryListView extends StatefulWidget {
//   const HistoryListView({Key? key}) : super(key: key);

//   @override
//   State<HistoryListView> createState() => _HistoryListViewState();
// }

// /// The state class for HistoryListView.
// class _HistoryListViewState extends State<HistoryListView> {
//   /// Needed so that [MyAppState] can tell [AnimatedList] below to animate
//   /// new items.
//   final _key =
//       GlobalKey<
//         AnimatedListState
//       >(); // A GlobalKey to control the AnimatedList's state.

//   /// Used to "fade out" the history items at the top, to suggest continuation.
//   static const Gradient _maskingGradient = LinearGradient(
//     // This gradient goes from fully transparent to fully opaque black...
//     colors: [Colors.transparent, Colors.black],
//     // ... from the top (transparent) to half (0.5) of the way to the bottom.
//     stops: [0.0, 0.5],
//     begin: Alignment.topCenter, // Start the gradient from the top.
//     end: Alignment.bottomCenter, // End the gradient at the bottom.
//   );

//   @override
//   Widget build(BuildContext context) {
//     final appState = context
//         .watch<MyAppState>(); // Watch MyAppState for changes.
//     appState.historyListKey =
//         _key; // Provide the AnimatedList's key to MyAppState.

//     return ShaderMask(
//       // Applies a shader (like a gradient) to its child.
//       shaderCallback: (bounds) =>
//           _maskingGradient.createShader(bounds), // Create the gradient shader.
//       // This blend mode takes the opacity of the shader (i.e. our gradient)
//       // and applies it to the destination (i.e. our animated list).
//       blendMode: BlendMode
//           .dstIn, // Blends the shader with the child, making the top transparent.
//       child: AnimatedList(
//         // A list that animates items when they are inserted or removed.
//         key: _key, // Use the GlobalKey to control this AnimatedList.
//         reverse:
//             true, // Display items in reverse order (newest at the top visually).
//         padding: EdgeInsets.only(
//           top: 100,
//         ), // Add padding at the top to make space for the fading effect.
//         initialItemCount: appState
//             .history
//             .length, // Set the initial number of items in the list.
//         itemBuilder: (context, index, animation) {
//           // Function to build each item in the list.
//           final pair = appState
//               .history[index]; // Get the word pair for the current index from history.
//           return SizeTransition(
//             // Animates the size of the item when it appears/disappears.
//             sizeFactor: animation, // The animation controller for the size.
//             child: Center(
//               child: TextButton.icon(
//                 // A text button with an icon.
//                 onPressed: () {
//                   // Callback when the button is pressed.
//                   appState.toggleFavorite(
//                     pair,
//                   ); // Toggle the favorite status of this specific history item.
//                 },
//                 icon: appState.favorites.contains(pair)
//                     ? Icon(
//                         Icons.favorite,
//                         size: 12,
//                       ) // Show a small favorite icon if it's a favorite.
//                     : SizedBox(), // Otherwise, show an empty box (no icon).
//                 label: Text(
//                   pair.asLowerCase, // Display the word pair in lowercase.
//                   semanticsLabel:
//                       pair.asPascalCase, // Accessibility label for the text.
//                 ),
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
