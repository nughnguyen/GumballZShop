import 'package:flutter/material.dart';

import '../../../utils/constants/sizes.dart';



class GRoundedImage extends StatelessWidget {
  const GRoundedImage({
    super.key,
    this.border,
    this.padding,
    this.onPressed,
    this.width, // Tối ưu: Để null mặc định để lớp cha tự áp width linh hoạt (như double.infinity)
    this.height,
    this.applyImageRadius = true,
    required this.imageUrl,
    this.fit = BoxFit.contain,
    this.backgroundColor,
    this.isNetworkImage = false,
    this.borderRadius = GSizes.md,
  });

  final double? width, height;
  final String imageUrl;
  final bool applyImageRadius;
  final BoxBorder? border;
  final Color? backgroundColor;
  final BoxFit? fit;
  final EdgeInsetsGeometry? padding;
  final bool isNetworkImage;
  final VoidCallback? onPressed;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: width,
        height: height,
        padding: padding,
        decoration: BoxDecoration(
          border: border,
          color: backgroundColor,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: ClipRRect(
          borderRadius: applyImageRadius
              ? BorderRadius.circular(borderRadius)
              : BorderRadius.zero,
          child: Image(
            fit: fit,
            image: isNetworkImage
                ? NetworkImage(imageUrl)
                : AssetImage(imageUrl) as ImageProvider,
          ),
        ), // ClipRRect
      ), // Container
    ); // Đfont SỬA: Gom đúng dấu ngoặc đóng hàm kết thúc GestureDetector tại đây, xóa bỏ dấu phẩy thừa cũ gây lỗi compile
  }
}