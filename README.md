# adres_mobprog

## Laboratory Activity 2A: List Widgets

This Flutter application implements a social media-style home screen and notification screen using reusable widgets and dynamic lists.

### Implemented enhancements

- Added 10 feed posts generated with `ListView.builder`.
- Added 20 notifications in `NotificationScreen` using the reusable `CustomInfo` widget.
- Each post has a name, avatar, date, like count, content, and optional image placeholder.
- Added dynamic AppBar titles that change for Home, Notifications, Messages, and Profile.
- Expanded the bottom navigation from two items to four items.
- Changed the application name to **Cyrus Connect**.
- Updated the color palette in `constants.dart`.

### Laboratory discussion

I managed the posts and notifications efficiently by storing each item in a Dart list and rendering it through `ListView.builder`. This builds visible list entries on demand, avoids manually repeating 10 or 20 widgets, and makes the UI easier to maintain. Reusable widgets such as `PostCard` and `CustomInfo` keep the layout consistent while accepting parameters for names, descriptions, dates, likes, avatars, and optional images.

The most important enhancement was the dynamic post model. I represented image support with `hasImage` and `imagePath`, allowing a post to include a placeholder or no image. Dates and values are passed as separate properties instead of hardcoding one layout. The challenge was keeping the existing layout compatible while adding ten varied entries; I solved this by giving image and count values sensible defaults in `PostCard`.

The dynamic AppBar title was handled by maintaining the selected bottom-navigation index and referencing a title list from the current index. The PageView and navigation callback keep the selected page and AppBar synchronized. Adding more navigation destinations required coordinating four list entries with four PageView children. I also handled PageView swiping and bottom-navigation taps through separate callbacks.

The palette was centralized in `constants.dart`, so changing primary, secondary, dark, light, and text colors updates related widgets consistently. The main challenge was preserving readable contrast; I used a purple palette with a light background and dark text for cards and labels.

## Laboratory Activity 3A: Layout Widgets

### Implemented enhancements

1. Added a reusable `ProfileScreen` and customized the profile name to **Albert Adres**.
2. Updated the news feed and notification displays to support both asset and network images, with a person or image placeholder when values are empty or fail to load.
3. Customized the profile totals to **999,999 followers** and **500,888 following**.
4. Renamed the reusable feed card to `PostCard` and reused it for both the news feed and profile post tab.
5. Added an About tab with profile details and a Photos tab using `GridView.builder`.
6. Added a reusable `CustomButton` widget for Follow and Message actions.
7. Renamed `NotificationItem` to `CustomInfo` and added a profile tab to the bottom navigation.

### Laboratory Discussion

The profile layout was separated into a dedicated `profile_screen.dart`, while reusable UI was placed in `custom_button.dart`, `post_card.dart`, and `custom_info.dart`. `ProfileScreen` uses the provider package and `ChangeNotifier` to manage the selected Posts, About, and Photos tab, while the widgets receive values through constructor parameters. The former `NewsFeedCard` became `PostCard`, allowing the same wall-post layout to be reused on the news feed and profile screen. `CustomInfo` follows the same reusable pattern for notifications.

Asset images are loaded with `Image.asset`, while network images use `Image.network`. Each widget checks whether a URL or asset path is empty and provides an image or person fallback; network loading failures also use `errorBuilder`. This keeps the list layouts stable when content is missing.

The main challenges were keeping the navigation state synchronized with PageView and replacing several repeated widget names consistently. I solved these by reusing the existing page-controller callbacks and by making the profile tab state a small `ChangeNotifier`. The other challenge was organizing the profile without overflow; I used a `Stack` for the cover and avatar, `Row` widgets for profile actions, and `GridView.builder` for a scroll-safe photo gallery.
