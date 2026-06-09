import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../common/widgets/appBar/appbar.dart';
import '../../../../../common/widgets/custom_shapes/curved_edges/curved_edges_widget.dart';
import '../../../../../common/widgets/icon/g_circular_icon.dart';
import '../../../../../common/widgets/images/g_rounded_image.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/image_strings.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/helpers/helper_functions.dart';

class GProductImageSlider extends StatelessWidget {
  const GProductImageSlider({
    super.key,
  });



  @override
  Widget build(BuildContext context) {
    final dark = GHelperFunctions.isDarkMode(context);
    return GCurvedEdgeWidget(
      // Đã sửa tên widget theo đúng file hệ thống của bạn
      child: Container(
        color: dark ? GColors.darkerGrey : GColors.light,
        child: Stack(
          children: [
            /// 1.1 Ảnh lớn hiển thị chính ở trung tâm (Main Large Image)
            const SizedBox(
              height: 400,
              child: Padding(
                padding: EdgeInsets.all(GSizes.productImageRadius * 2),
                child: Center(
                  child: Image(
                    image: AssetImage(GImages.productImage1),
                  ),
                ),
              ),
            ),

            /// 1.2 Thanh trượt danh sách ảnh nhỏ nằm đè lên chân ảnh lớn (Image Slider)
            /// ĐÃ SỬA: Dùng Positioned để ghim sát đáy khối ảnh lớn và căn cách lề chuẩn chỉ
            Positioned(
              right: 0,
              bottom: 30,
              left: GSizes.defaultSpace,
              child: SizedBox(
                height: 80,
                // ĐÃ SỬA: Cố định chiều cao để ListView không phình vô hạn gây crash
                child: ListView.separated(
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  // ĐÃ SỬA: Ép danh sách cuộn theo chiều ngang
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: 4,
                  separatorBuilder: (_, __) =>
                  const SizedBox(width: GSizes.spaceBtwItems),
                  itemBuilder: (_, index) => GRoundedImage(
                    width: 80,
                    backgroundColor: dark
                        ? GColors.dark
                        : GColors.white,
                    border: Border.all(color: GColors.primaryColor),
                    // Đã đồng bộ hằng số màu primary của bạn
                    padding: const EdgeInsets.all(GSizes.sm),
                    imageUrl: GImages.productImage10,
                  ),
                ),
              ),
            ),

            /// Bạn sẽ thêm thanh GAppBar tích hợp nút Wishlist/Back nằm đè lên trên cùng tại đây...
            GAppBar(
              showBackArrow: true,
              actions: [
                GCircularIcon(icon: Iconsax.heart5, color: Colors.red),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
