// Re-export site_shared SiteSwitcher with isFlutter: false for Dart site.
import 'package:jaspr/jaspr.dart';
import 'package:site_shared/components/layout/site_switcher.dart' as shared;

export 'package:site_shared/components/layout/site_switcher.dart'
    hide SiteSwitcher;

@client
final class SiteSwitcher extends StatelessComponent {
<<<<<<< pt
  const SiteSwitcher();

  @override
  Component build(BuildContext _) => const Dropdown(
    id: 'site-switcher',
    children: [
      DropdownToggle(Button(icon: 'apps', title: 'Visite sites relacionados.')),
      DropdownContent(
        nav(
          classes: 'dropdown-menu',
          attributes: {
            'role': 'menu',
          },
          [
            ul(
              [
                _SiteWordMarkListEntry(
                  name: 'Dart',
                  href: '/',
                  current: true,
                ),
                _SiteWordMarkListEntry(
                  name: 'Dart',
                  subtype: 'API',
                  href: 'https://api.dart.dev',
                ),
                _SiteWordMarkListEntry(
                  name: 'DartPad',
                  href: 'https://dartpad.dev',
                ),
                _SiteWordMarkListEntry(
                  name: 'pub.dev',
                  href: 'https://pub.dev',
                ),
              ],
            ),
          ],
        ),
      ),
    ],
  );
}

class _SiteWordMarkListEntry extends StatelessComponent {
  const _SiteWordMarkListEntry({
    required this.href,
    required this.name,
    this.subtype,
    this.current = false,
  });

  final String href;
  final String name;
  final String? subtype;
  final bool current;

  String get _combinedName => '$name${subtype != null ? ' $subtype' : ''}';
||||||| base_en
  const SiteSwitcher();

  @override
  Component build(BuildContext _) => const Dropdown(
    id: 'site-switcher',
    children: [
      DropdownToggle(Button(icon: 'apps', title: 'Visit related sites.')),
      DropdownContent(
        nav(
          classes: 'dropdown-menu',
          attributes: {
            'role': 'menu',
          },
          [
            ul(
              [
                _SiteWordMarkListEntry(
                  name: 'Dart',
                  href: '/',
                  current: true,
                ),
                _SiteWordMarkListEntry(
                  name: 'Dart',
                  subtype: 'API',
                  href: 'https://api.dart.dev',
                ),
                _SiteWordMarkListEntry(
                  name: 'DartPad',
                  href: 'https://dartpad.dev',
                ),
                _SiteWordMarkListEntry(
                  name: 'pub.dev',
                  href: 'https://pub.dev',
                ),
              ],
            ),
          ],
        ),
      ),
    ],
  );
}

class _SiteWordMarkListEntry extends StatelessComponent {
  const _SiteWordMarkListEntry({
    required this.href,
    required this.name,
    this.subtype,
    this.current = false,
  });

  final String href;
  final String name;
  final String? subtype;
  final bool current;

  String get _combinedName => '$name${subtype != null ? ' $subtype' : ''}';
=======
  const SiteSwitcher({super.key});
>>>>>>> new_en

  @override
<<<<<<< pt
  Component build(BuildContext _) {
    return li(
      [
        a(
          href: href,
          classes: ['site-wordmark', if (current) 'current-site'].toClasses,
          attributes: {
            'role': 'menuitem',
            'title': 'Ir para o site $_combinedName.',
            'aria-label': 'Ir para o site $_combinedName.',
          },
          [
            const img(
              src: '/assets/img/logo/dart-192.svg',
              alt: 'Logo do Dart',
              width: 20,
              height: 20,
            ),
            span(
              classes: 'name',
              attributes: {
                'translate': 'no',
              },
              [.text(name)],
            ),
            if (subtype case final subtype?)
              span(
                classes: 'subtype',
                [.text(subtype)],
              ),
          ],
        ),
      ],
    );
  }
||||||| base_en
  Component build(BuildContext _) {
    return li(
      [
        a(
          href: href,
          classes: ['site-wordmark', if (current) 'current-site'].toClasses,
          attributes: {
            'role': 'menuitem',
            'title': 'Navigate to the $_combinedName website.',
            'aria-label': 'Navigate to the $_combinedName website.',
          },
          [
            const img(
              src: '/assets/img/logo/dart-192.svg',
              alt: 'Dart logo',
              width: 20,
              height: 20,
            ),
            span(
              classes: 'name',
              attributes: {
                'translate': 'no',
              },
              [.text(name)],
            ),
            if (subtype case final subtype?)
              span(
                classes: 'subtype',
                [.text(subtype)],
              ),
          ],
        ),
      ],
    );
  }
=======
  Component build(BuildContext context) =>
      const shared.SiteSwitcher(isFlutter: false);
>>>>>>> new_en
}
