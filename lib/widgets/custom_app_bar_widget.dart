import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    super.key,
    this.isTitle = true,
  });

  final bool isTitle;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      centerTitle: false,
      title: isTitle == true ? Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [Text('Your location'), Text('Toshkent Uzbekiston')],
      ) : SizedBox(),
      actions: [
        IconButton(onPressed: () {}, icon: Icon(Icons.settings)),
        IconButton(onPressed: () {}, icon: Icon(Icons.notification_add)),
      ],
    );
  }

  @override
  Size get preferredSize => Size(double.infinity, 50);
}
