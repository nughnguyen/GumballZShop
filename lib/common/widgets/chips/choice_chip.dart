import 'package:flutter/material.dart';
import 'package:gumballzshop/common/widgets/custom_shapes/containers/circular_container.dart';
import 'package:gumballzshop/utils/constants/colors.dart';
import 'package:gumballzshop/utils/helpers/helper_functions.dart';

/// -- Hầu hết các thuộc tính Styling cốt lõi đã được định nghĩa sẵn trong Utils -> Themes -> ChipTheme.dart
class GChoiceChip extends StatelessWidget {
  const GChoiceChip({
    super.key,
    required this.text,
    required this.selected,
    this.onSelected,
  });

  final String text;
  final bool selected;
  final void Function(bool)? onSelected;

  @override
  Widget build(BuildContext context) {
    final isColor = GHelperFunctions.getColor(text) != null;

    return Theme(
      data: Theme.of(context).copyWith(canvasColor: Colors.transparent),
      child: ChoiceChip(
        // Nếu là màu sắc -> ẩn text đi (SizedBox rỗng), nếu không phải màu (như Size S/M/L) -> hiển thị chữ text
        label: isColor ? const SizedBox() : Text(text),
        selected: selected,
        onSelected: onSelected,
        labelStyle: TextStyle(color: selected ? GColors.white : null),
      
        // Hiển thị vòng tròn màu sắc nếu chuỗi text truyền vào là một màu hợp lệ
        avatar: isColor
            ? GCircularContainer(width: 50, height: 50, backgroundColor: GHelperFunctions.getColor(text)!)
            : null,
      
        // Cấu hình đệm và hình dáng: Ép thành hình tròn xoe nếu là ô màu sắc
        labelPadding: isColor ? const EdgeInsets.all(0) : null, // Giúp căn icon/màu vào chính giữa
        padding: isColor ? const EdgeInsets.all(0) : null,
        shape: isColor ? const CircleBorder() : null,
        backgroundColor: isColor ? GHelperFunctions.getColor(text)! : null,
      ),
    ); // ChoiceChip
  }
}