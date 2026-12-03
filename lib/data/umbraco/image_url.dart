import 'package:method_conf_app/env.dart';

String imageUrl(String url, {int? width, int? height}) {
  // Allows base URLs on different domains, but also still resolves relative urls
  final parsedUrl = Uri.parse(Env.umbracoBaseUrl).resolve(url);
  if (width == null && height == null) {
    return parsedUrl.toString();
  }

  return parsedUrl
      .replace(
        queryParameters: {
          ...parsedUrl.queryParametersAll,
          if (width != null) 'width': width.toString(),
          if (height != null) 'height': height.toString(),
        },
      )
      .toString();
}
