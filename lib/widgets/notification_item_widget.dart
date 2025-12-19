import 'package:financial_familia/common_imports.dart';
import '../theme/app_colors.dart';
import 'custom_text_widget.dart';

class NotificationItem extends StatefulWidget {
  final String userName;
  final String message;
  final String timeAgo;
  final void Function()? onTap;

  const NotificationItem({
    Key? key,
    required this.userName,
    required this.message,
    required this.timeAgo,
    this.onTap,
  }) : super(key: key);

  @override
  State<NotificationItem> createState() => _NotificationItemState();
}

class _NotificationItemState extends State<NotificationItem> {
  bool _isSelected = false;

  void _handleTap() async {
    setState(() {
      _isSelected = true;
    });

    await Future.delayed(const Duration(milliseconds: 100));

    if (widget.onTap != null) {
      widget.onTap!();
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _handleTap,
      child: Column(
        children: [
          Container(
            color: _isSelected ? AppColors.appbarBackgroundColor : Colors.transparent,
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CustomTextWidget(
                      text: widget.userName,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      fontColor: AppColors.lightBlack,
                    ),
                   4.horizontalSpace,
                    Expanded(
                      child: CustomTextWidget(
                        text:  widget.message,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        fontColor: AppColors.lightBlack,
                          textOverflow: TextOverflow.ellipsis
                      ),
                    ),
                  ],
                ),
                4.verticalSpace,
                CustomTextWidget(
                  text: widget.timeAgo,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                  fontColor: AppColors.lightBlack,
                ),
              ],
            ),
          ),
          const Divider(),

        ],
      ),
    );
  }
}
