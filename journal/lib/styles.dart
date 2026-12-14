import 'package:jaspr/dom.dart';

/// Global stylesheet with all styles for the site.
List<StyleRule> get siteStyles => [
  // Import Roboto font
  css.import('https://fonts.googleapis.com/css?family=Roboto'),
  
  // Base styles
  css('html, body').styles(
    width: 100.percent,
    minHeight: 100.vh,
    padding: .zero,
    margin: .zero,
    fontFamily: const .list([FontFamily('Roboto'), FontFamilies.sansSerif]),
  ),
  
  // Typography
  css('h1').styles(
    margin: Spacing.only(bottom: 1.5.rem),
    fontSize: 2.5.rem,
    fontWeight: .w700,
    color: const Color('#111111'),
  ),
  css('h2').styles(
    margin: Spacing.symmetric(vertical: 1.5.rem, horizontal: 0.rem),
    fontSize: 1.5.rem,
    fontWeight: .w600,
    color: const Color('#222222'),
  ),
  css('h3').styles(
    margin: Spacing.only(bottom: 0.75.rem),
    fontSize: 1.25.rem,
    fontWeight: .w500,
    color: const Color('#333333'),
  ),
  css('h4').styles(
    margin: Spacing.symmetric(vertical: 0.75.rem, horizontal: 0.rem),
    fontSize: 1.15.rem,
    fontWeight: .w500,
    color: const Color('#444444'),
  ),
  css('p').styles(
    margin: Spacing.only(bottom: 1.rem),
    color: const Color('#555555'),
  ),
  css('strong').styles(
    color: const Color('#111111'),
    fontWeight: .w600,
  ),
  
  // Layout
  css('section').styles(
    maxWidth: 900.px,
    margin: Spacing.zero,
    padding: Spacing.symmetric(vertical: 2.rem, horizontal: 1.5.rem),
  ),
  css('div').styles(
    margin: Spacing.only(bottom: 1.5.rem),
  ),
  css('nav').styles(
    margin: Spacing.symmetric(vertical: 1.5.rem, horizontal: 0.rem),
    display: .flex,
  ),
  css('nav a').styles(
    color: const Color('#0066cc'),
    textDecoration: TextDecoration(line: .underline),
    fontWeight: .w500,
  ),
  css('span').styles(
    margin: Spacing.only(right: 1.rem),
    color: const Color('#666666'),
    fontSize: 0.95.rem,
  ),
  
  // Lists
  css('ul, ol').styles(
    margin: Spacing.only(bottom: 1.rem, top: 0.5.rem),
    padding: Spacing.only(left: 1.5.rem),
  ),
  css('li').styles(
    margin: Spacing.only(bottom: 0.5.rem),
    color: const Color('#444444'),
  ),
  
  // Header
  css('header', [
    css('&').styles(
      display: .flex,
      padding: .all(1.em),
      justifyContent: .center,
    ),
    css('nav', [
      css('&').styles(
        display: .flex,
        height: 3.em,
        radius: .all(.circular(10.px)), 
        overflow: .clip,
        justifyContent: .spaceBetween,
        backgroundColor: const Color('#01589B'),
      ),
      css('a', [
        css('&').styles(
          display: .flex,
          height: 100.percent,
          padding: .symmetric(horizontal: 2.em),
          alignItems: .center,
          color: Colors.white,
          fontWeight: .w700,
          textDecoration: TextDecoration(line: .none),
        ),
        css('&:hover').styles(
          backgroundColor: const Color('#0005'),
        ),
      ]),
      css('div.active', [
        css('&').styles(position: .relative()),
        css('&::before').styles(
          content: '',
          display: .block,
          position: .absolute(bottom: 0.5.em, left: 20.px, right: 20.px),
          height: 2.px,
          radius: .circular(1.px),
          backgroundColor: Colors.white,
        ),
      ])
    ]),
  ]),
];