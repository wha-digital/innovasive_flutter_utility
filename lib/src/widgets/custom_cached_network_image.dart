import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class CustomCachedNetworkImage extends StatelessWidget {
  const CustomCachedNetworkImage({
    super.key,
    required this.imageUrl,
    this.width,
    this.height,
    this.imageError,
    this.fit,
    this.defaultImage,
    this.color,
    this.border,
    this.borderRadius,
    this.fadeInDuration = const Duration(milliseconds: 500),
    this.fadeOutDuration = const Duration(milliseconds: 1000),
    this.placeholder,
    this.errorWidget,
    this.imageBuilder,
    this.urlErrorBuilder,
  });

  final String imageUrl;
  final double? width;
  final double? height;
  final Widget? imageError;
  final BoxFit? fit;
  final Color? color;
  final BoxBorder? border;
  final BorderRadiusGeometry? borderRadius;
  final Widget? defaultImage;
  final Duration fadeInDuration;
  final Duration fadeOutDuration;
  final Widget Function(BuildContext context, String url)? placeholder;
  final Widget Function(BuildContext context, String url, dynamic error)? errorWidget;
  final Widget Function(BuildContext context, ImageProvider<Object> imageProvider)? imageBuilder;
  final Widget Function(BuildContext context)? urlErrorBuilder;

  @override
  Widget build(BuildContext context) {
    if (imageUrl.isNotEmpty && Uri.parse(imageUrl).isAbsolute) {
      return CachedNetworkImage(
        color: color,
        imageUrl: imageUrl,
        useOldImageOnUrlChange: true,
        fadeInDuration: fadeInDuration,
        fadeOutDuration: fadeOutDuration,
        fit: fit ?? BoxFit.cover,
        placeholder: placeholder ??
            (context, url) {
              return Container(
                width: width,
                height: height,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: borderRadius,
                ),
              );
            },
        imageBuilder: imageBuilder ??
            (context, imageProvider) {
              return Container(
                width: width,
                height: height,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  border: border,
                  borderRadius: borderRadius,
                  image: DecorationImage(image: imageProvider, fit: fit ?? BoxFit.cover),
                ),
              );
            },
        errorWidget: errorWidget ??
            (context, url, error) {
              return Container(
                width: width,
                height: height,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  border: border,
                  color: color,
                  borderRadius: borderRadius,
                ),
              );
            },
      );
    } else {
      return urlErrorBuilder?.call(context) ?? Placeholder(fallbackWidth: width ?? 400, fallbackHeight: height ?? 400);
    }
  }
}
