import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../secrets/api_secrets.dart';
import '../theme/app_colors.dart';

class MsgChatWidget extends StatelessWidget {
  final bool isReceiver;
  final String msg;
  final String receiverDpUrl;
  final String senderDpUrl;

  const MsgChatWidget({
    super.key,
    required this.isReceiver,
    required this.msg,
    required this.receiverDpUrl,
    required this.senderDpUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
      child: Row(
        mainAxisAlignment: isReceiver ? MainAxisAlignment.start : MainAxisAlignment.end,
        children: [
          if (isReceiver)
            CircleAvatar(
              radius: 18,
              backgroundImage: (receiverDpUrl.isNotEmpty)
                  ? NetworkImage(ApiSecrets.imageUrlFor(receiverDpUrl))
                  : null,
              child: receiverDpUrl.isEmpty
                  ? const Icon(Icons.person, size: 18) // fallback avatar
                  : null,
            ),
          if (isReceiver) const SizedBox(width: 8),

          Container(
            constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.65),
            padding: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 10.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: isReceiver ? AppColors.appbarBackgroundColor : AppColors.appbarBackgroundColor,
            ),
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Text(
                msg,
                textAlign: isReceiver ? TextAlign.start : TextAlign.end,
                // style: GoogleFonts.poppins(
                //   fontSize: 12.sp,
                //   fontWeight: FontWeight.w400,
                //   color: AppColors.primary,
                // ),
              ),
            ),
          ),

          if (!isReceiver) const SizedBox(width: 8),
          if (!isReceiver)
            CircleAvatar(
              radius: 18,
              backgroundImage: (senderDpUrl.isNotEmpty)
                  ? NetworkImage(ApiSecrets.imageUrlFor(senderDpUrl))
                  : null,
              child: senderDpUrl.isEmpty
                  ? const Icon(Icons.person, size: 18)
                  : null,
            ),

        ],
      ),
    );
  }
}
