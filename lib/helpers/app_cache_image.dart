import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:handmark_customer_app/helpers/helper.dart';

class AppCacheImage extends StatefulWidget {
  final String imageUrl;
  final double? height;
  final double? width;
  const AppCacheImage(
      {super.key, required this.imageUrl, this.height, this.width});

  @override
  State<AppCacheImage> createState() => _AppCacheImageState();
}

class _AppCacheImageState extends State<AppCacheImage> {
  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: widget.imageUrl,
      fit: BoxFit.cover,
      placeholder: (context, url) => Container(
        color: Colors.grey[200],
        child: Center(
          child: CircularProgressIndicator(
            color: AppColors.primaryThemeColor,
            strokeWidth: 2,
          ),
        ),
      ),
      errorWidget: (context, url, error) {
        print('Image loading error: $error for URL: $url');
        return Container(
          color: Colors.grey[200],
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.image_not_supported,
                  color: Colors.grey[400], size: 30),
              SizedBox(height: 4),
              Text('No Image',
                  style: TextStyle(color: Colors.grey[600], fontSize: 10)),
            ],
          ),
        );
      },
      height: widget.height,
      width: widget.width,
    );
  }
}
