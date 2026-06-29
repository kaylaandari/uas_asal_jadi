import 'package:flutter/material.dart';
import 'package:project_uts/utils/app_text_styles.dart';
import 'package:project_uts/utils/app_colors.dart';

class EmailSentDialog extends StatefulWidget {
  final String email;
  final Widget nextPage;

  const EmailSentDialog({
    super.key,
    required this.email,
    required this.nextPage,
  });

  @override
  State<EmailSentDialog> createState() => _EmailSentDialogState();
}

class _EmailSentDialogState extends State<EmailSentDialog> {
  bool isResend = false;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Center(
              child: Text(
                isResend
                    ? "We've just send another email to\n${widget.email}"
                    : "Check your email to change your password",
                textAlign: TextAlign.center,
                style: AppTextStyles.eighteen.copyWith(color: AppColors.black),
              ),
            ),
          ),

          const Divider(height: 1),

          InkWell(
            onTap: () {
              Navigator.pop(context);

              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => widget.nextPage),
              );
            },

            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),

              child: SizedBox(
                width: double.infinity,
                child: Text(
                  "I received the email",
                  textAlign: TextAlign.center,
                  style: AppTextStyles.fifteen.copyWith(color: Colors.blue),
                ),
              ),
            ),
          ),

          const Divider(height: 1),

          InkWell(
            onTap: () {
              setState(() {
                isResend = true;
              });
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),

              child: SizedBox(
                width: double.infinity,
                child: Text(
                  "I didn't receive any email",
                  textAlign: TextAlign.center,
                  style: AppTextStyles.fifteen.copyWith(color: Colors.red),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
