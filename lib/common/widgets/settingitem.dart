import 'package:getx_default/utils/AppConstant.dart';
import 'package:flutter/material.dart';

class SettingItem extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onPressed;

  SettingItem(this.title, this.icon, this.onPressed);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onPressed,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10)),
      tileColor: Colors.white,
      leading: Icon(
        icon,
        color: green,
      ),
      trailing: const Icon(
        Icons.chevron_right,
        color: green,
      ),
      title: Text(title,style: TextStyle(fontSize: 15),),
    );
  }

}