## 0.0.151

- `BottomBarCustom` can now match a glass "pill" design. New optional parameters (defaults keep the previous look): `selectedBackgroundColor` (rounded highlight behind the active tab), `blur` (glass effect), `radius`, `horizontalMargin`, `showFade` (gradient behind the floating bar), `innerPadding`, `titleFontSize`, `boldSelectedTitle` and `titleGap`.
- Much smaller web builds: text styles no longer use `GoogleFonts.getFont(name)`, which forced the whole Google Fonts catalogue (~5 MB of JS) into every app. Fonts are now resolved from `PizzacornTextConfig.fontBuilders`, which includes Montserrat, Poppins, Lato, Inter, Roboto, Open Sans, Raleway, League Gothic, Work Sans, Nunito, DM Sans and Oswald. **If your app uses another Google Font**, register it once at startup: `PizzacornTextConfig.registerFont('Barlow', GoogleFonts.barlow);`. Unregistered families are used as plain `fontFamily` (for fonts bundled as assets) and print a warning in debug mode.

## 0.0.150

- Fixed `SegmentedCupertinoCustom` labels overflowing their segment: the label is now limited to one line and ellipsized when it does not fit.

## 0.0.149

- Added `AdaptiveNavigationScaffold` with compact bottom navigation, wide sidebar navigation, notifications, and an optional primary action.
- Made layouts, popups, dropdowns, and information sheets adapt to available space and larger text. Added keyboard interaction, clearer focus, and higher default text contrast.
- Added optional field submission and autofill settings to `TextFieldCustom`. Searchable dropdowns support accent-insensitive filtering and keyboard selection.
- Added adaptive grid columns, manual page loading, configurable loading indicators and messages, retry actions, and `queryKey` for filtered pagination. Stale page responses are discarded after refresh.
- Fixed loading overlay dismissal so it preserves the current route, expanded grids so they display every option, and chart rebuilding so it keeps the active request and offers retry.
- Added a browser gallery and widget tests covering the adaptive components.

## 0.0.148

#### Fixed CropPage freezing on web: it used dart:io and path_provider to save the cropped image, which throw on web and left the loading overlay on forever. On web it now returns only the bytes (empty path), and a disk error no longer blocks the flow.
#### Added optional outlined mode to TextFieldCustom (`outlined`, `borderColor`, `borderColorFocus`, `borderWidth`) using the COLOR_BORDER_NOFOCUS / COLOR_BORDER_FOCUS and BORDER_SIZE tokens. Default look is unchanged.
#### Added `passwordVisibleIcon` and `passwordHiddenIcon` to TextFieldCustom, plus a tooltip on the password toggle.
#### Added `password`, `outlined`, `height`, `radius`, `titleSize`, `colorFill`, `iconColor`, `borderColor` and password icons to TitleAndTextField.
#### Added `innerPadding`, `backgroundRadius` and `textSize` to SegmentedControlCustom so the thumb can sit inside its background.
#### Added `color`, `checkColor`, `linkColor` and `linkFontWeight` to CheckboxPolitics.
#### Added CheckBulletCustom (check circle + text) and DividerTextCustom (divider with centered text).
#### Added `selectedTextStyle` to DropdownCustom.
#### Changed DropdownCustom's default `contentPadding` to horizontal 20 with no vertical padding, so the text is no longer clipped when `height` is small (e.g. 44). The content stays vertically centered, so taller dropdowns look the same.

## 0.0.147

#### Allow up to 100 lines in BottomSheetInfo title and body text.

## 0.0.146

#### Added configurable border visibility and color plus shadow visibility to BottomBarCustom.
#### Added optional border visibility to DisclaimerWidget and ContainerHelp.

## 0.0.145

#### Kept TextFieldCustom's input height when validation or helper text appears below it.

## 0.0.144

#### Added optional `textStyle` to ButtonCustom and TextButtonCustom for customizing button labels.

## 0.0.143

#### Added `hasShadow` to BottomSheetCustomOneButton so its shadow can be disabled without changing existing usage.

## 0.0.142

#### Added optional leading widgets to SelectorList and SelectorListItem, allowing colored containers beside each option.

## 0.0.141

#### Added selected and unselected counter text colors to all segmented controls.
#### Added configurable selected gradients and animation to SegmentedControlCustom and SegmentedTabCustom.

## 0.0.140

#### Added configurable notification sending, NotificationCustomModel, and a paginated notifications page with per-type appearance and optional AppBar.
#### Added an example Cloud Function payload for notification navigation.

## 0.0.139

#### Renamed disclaimerWidget to DisclaimerWidget and added an optional TextStyle for its text.

## 0.0.138

#### Fixed runtime type errors when itemFilter uses a model type through the dynamic pagination provider.

## 0.0.137

#### Added optional itemFilter and maxFetchBatches to Firestore pagination so pages can be filled with visible items.
#### Added a load-more action when filtering leaves the initial list or grid empty.

## 0.0.136

#### Added configurable contentPadding to DropdownCustom.

## 0.0.135

#### Added configurable itemPadding to SelectorList.
#### Added StepSliderCustom with discrete steps, labels, and configurable track and thumb styles.

## 0.0.134

#### Added configurable unselectedBackgroundColor to SelectorList.

## 0.0.133

#### Made SelectorList images fill each option's height while keeping configurable width.
#### Replaced dropdown SVG arrows with configurable uicons icons.
#### Added selected and unselected counter circle colors to SegmentedCupertinoCustom.
#### Added per-option menu styling to DropdownCustom.

## 0.0.132

#### Added independent selected and unselected subtitle text styles to SelectorList.
#### Added optional icons to disclaimerWidget, ContainerHelp, and BottomSheetInfo disclaimers.

## 0.0.131

#### Added configurable counter placement and badges to SegmentedCupertinoCustom.
#### Added solid or animated linear and radial selection gradients to SegmentedCupertinoCustom.
#### Added per-option images and subtitles to SelectorList.
#### Added selected colors, gradients, sizing, and external-value updates to DropdownCustom.

## 0.0.130

#### Added MultiSelector with configurable colors, text styles, and solid or gradient selected backgrounds.
#### Added fixed and animated linear, radial, and sweep gradients to AnimatedGradientBorder and SelectorList.

## 0.0.129

#### Added horizontal and multi-row layouts to SelectorList with configurable rows, columns, equal-width cells, and optional selected check.

## 0.0.128

#### Added OnboardingProgressSegments with segmented, gradient, and separated progress modes.
#### Added AnimatedGradientBorder for wrapping widgets with a rotating color border.
#### Added configurable solid and animated gradient backgrounds, borders, check colors, and selected/unselected text styles to SelectorList.

## 0.0.127

#### Added Spanish and English locale support to TextFieldPhoneCustom country names and picker labels.
#### Added the Pizzacorn development agent guidelines.

## 0.0.126

#### Added independent uppercase configuration for primary and secondary typography families.
#### Added integrated and floating layout modes to BottomBarCentral, with configurable height and bottom padding.

## 0.0.125

#### Added BottomSheetInfo and ContainerHelp reusable information widgets.
#### Added reusable disclaimerWidget support to BottomSheetInfo.
#### Simplified disclaimerWidget by reusing ContainerHelp without breaking its API.
#### Completed the MIT license and cleaned duplicated internal imports.
#### Fixed ImageCustom's missing default placeholder and AppBarHome's missing default logo.
#### Removed four unused direct dependencies to reduce package maintenance and resolution weight.

## 0.0.124

#### Added configurable language selector sheet backgrounds, text, selected border and drag handle colors.

## 0.0.123

#### Added AddressModel with street/name and province/state compatibility.

## 0.0.122

#### Added two-line body support to FeaturedTitle and FeaturedSubtitle.

## 0.0.121

#### Added locale and weekday label customization to MonthlyCalendar.

## 0.0.120

#### Added ImagePublish and onImagePressed appBarTitle/saveButtonTitle aliases for cropper labels.

## 0.0.119

#### Added configurable cropper app bar and save button titles.

## 0.0.118

#### Reduced default icon sizes and softened secondary text color for FeaturedTitle and FeaturedSubtitle.

## 0.0.117

#### Fixed TextFieldCustom maxLength layout and vertical text centering for taller single-line fields.

## 0.0.116

#### Added TextSubtitle support and visited-step accent state to AppbarStepper.

## 0.0.115

#### Added AppbarStepper and disclaimerWidget.
#### Updated appbar titles to use bold TextBody.

## 0.0.114

#### Added optional notification dots to BottomBarCustom and BottomBarCentral.

## 0.0.113

#### Added optional notification dots to SegmentedCupertinoCustom and SegmentedTabCustom.

## 0.0.112

#### Added typed MonthlyCalendar events with per-type indicator colors and custom widget support.

## 0.0.111

#### Set DatePickerField bottom sheet height to 400px.

## 0.0.110

#### Added maxLines support to SelectorList and forced option text alignment to the left.

## 0.0.109

#### Added optional padding and background color support to MonthlyCalendar.

## 0.0.108

#### Changed openBottomSheet default height to 700.

## 0.0.107

#### Added padding and background color support to SliverColumn.
#### Added SliverSpace with SPACE_MEDIUM as the default spacing.

## 0.0.106

#### Added per-corner border radius support to ImageCustom.
#### Added horizontal paginated list and SliverColumn helpers.

## 0.0.105

#### Added configurable center circle size to BottomBarCentral.

## 0.0.104

#### Added reusable birth date and measure pickers.
#### Fixed ImagePublish library placeholder asset.

## 0.0.103

#### Fixed package asset paths for Google and Apple social buttons.

## 0.0.102

#### Added social button icons and DragIndicatorCustom.

## 0.0.101

#### Added selector widgets and transparent bottom sheet background support.

## 0.0.93

#### LIKE ALWAYS... A LOT OF CHANGES
