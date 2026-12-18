import 'package:flutter/material.dart';

class CustomListTileWidget extends StatelessWidget {
  const new({
    super.key,
    required this.titleStyle,
    required this.colonStyle,
    required this.valueStyle,
    required this.context,
    this.leadingText,
    this.title,
    this.subtitle,
    this.trailing,
    this.toastMsg,
    this.onPressed,
  });

  final TextStyle titleStyle;
  final TextStyle colonStyle;
  final TextStyle valueStyle;
  final BuildContext context;
  final String? leadingText;
  final String? title;
  final String? subtitle;
  final IconData? trailing;
  final String? toastMsg;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      color: Colors.white,
      child: ListTile(
        leading: Text(
          leadingText ?? "N/A",
          style: titleStyle,
        ),
        title: Text(
          title ?? "Title here...",
          style: colonStyle,
        ),
        subtitle: Text(
          subtitle ?? "Subtitle here...",
          style: valueStyle,
        ),
        trailing: Icon(
          trailing ?? Icons.disabled_by_default,
        ),
        onTap:
            onPressed ??
            () {
              debugPrint("list tapped");
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(
                SnackBar(
                  content: Text(
                    toastMsg ?? "No any message to show",
                    style: colonStyle,
                  ),
                  backgroundColor: Colors.lightBlue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  dismissDirection: DismissDirection.up,
                  showCloseIcon: true,
                ),
              );
            },
      ),
    );
  }
}
