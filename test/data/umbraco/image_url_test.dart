import 'package:flutter_test/flutter_test.dart';
import 'package:method_conf_app/data/umbraco/image_url.dart';
import 'package:method_conf_app/env.dart';

void main() {
  test(
    'uses the media host from an absolute URL and sends both dimensions',
    () {
      expect(
        imageUrl(
          'https://media.methodconf.com/media/speaker.jpg',
          width: 50,
          height: 50,
        ),
        'https://media.methodconf.com/media/speaker.jpg?width=50&height=50',
      );
    },
  );

  test('resolves a relative media path against the CMS host', () {
    expect(
      imageUrl('/media/logo.png', height: 75),
      '${Uri.parse(Env.umbracoBaseUrl).origin}/media/logo.png?height=75',
    );
  });

  test('keeps existing query parameters when adding a dimension', () {
    final url = Uri.parse(
      imageUrl('/media/speaker.jpg?quality=80&width=300', width: 50),
    );

    expect(url.queryParameters, {'quality': '80', 'width': '50'});
  });
}
