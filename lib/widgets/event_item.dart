import 'package:event_app/app_them.dart';
import 'package:flutter/material.dart';

class EventItem extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Size screenSize = MediaQuery.sizeOf(context);
    TextTheme textTheme = Theme.of(context).textTheme;
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),

          child: Image.asset(
            'assets/image/meeting.png',
            height: screenSize.height * 0.23,
            width: double.infinity,
            fit: BoxFit.fill,
          ),
        ),
        Container(
          margin: EdgeInsets.all(6),
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppThem.wihte,
            borderRadius: BorderRadius.circular(8),
          ),

          child: Column(
            children: [
              Text(
                '21',
                style: textTheme.labelLarge!.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppThem.primaryColor,
                ),
              ),
              Text(
                'Nav',
                style: textTheme.titleSmall!.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppThem.primaryColor,
                ),
              ),
            ],
          ),
        ),
        Positioned(
          width: screenSize.width - 32,
          bottom: 8,
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 8),
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppThem.wihte,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Meeting for Updating The Development Method  , ',
                    style: textTheme.titleSmall!.copyWith(
                      color: AppThem.black,
                  
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                   
                  ),
                ),

                SizedBox(width: 8,),


  

                InkWell(
                  onTap: () {},
                  child: Icon(
                    Icons.favorite_rounded,
                    size: 24,
                    color: AppThem.primaryColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
