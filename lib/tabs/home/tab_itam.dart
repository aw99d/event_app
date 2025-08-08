import 'package:event_app/app_them.dart';
import 'package:flutter/material.dart';

class TabItam extends StatelessWidget {
  String label;
  IconData icon;
  bool isSelected;
  Color isSelectedForrgrounColor;
  Color unSelectedForrgrounColor;
  Color selectedBackGroundColor;

  TabItam({
    required this.icon,
    required this.isSelected,
    required this.label,
    required this.isSelectedForrgrounColor,
    required this.selectedBackGroundColor,
    required this.unSelectedForrgrounColor,
  });

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16 , vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? selectedBackGroundColor : Colors.transparent,
        border: isSelected ? null : Border.all(color: unSelectedForrgrounColor),
        borderRadius: BorderRadius.circular(46),
        
      ),
      child: Row(
        children: [
          Icon(
            icon,
            size: 24,
            color:
                isSelected
                    ? isSelectedForrgrounColor
                    : unSelectedForrgrounColor,
          ),
          SizedBox(width: 8),
          Text(
            label,
            style: textTheme.titleMedium!.copyWith(
              color:
                  isSelected
                      ? isSelectedForrgrounColor
                      : unSelectedForrgrounColor,
            ),
          ),
        ],
      ),
    );
  }
}
