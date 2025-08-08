import 'package:event_app/app_them.dart';
import 'package:flutter/material.dart';

class ProfileHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppThem.primaryColor,
        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(64))
      ),
      child: SafeArea(
        child: Row(
        
          children: [
            Image.asset('assets/image/profileimage.png' ,
            
            height: MediaQuery.sizeOf(context).height * 0.12,
            fit: BoxFit.fill,
            ),
            

            SizedBox(width: 16),
        
            Column(
               crossAxisAlignment: CrossAxisAlignment.start,
              children: [Text('John Safwat' , style: textTheme.headlineSmall!.copyWith(
                color: AppThem.wihte
              ),), 
              SizedBox(height: 10,),
              Text('johnsafwat.route@gmail.com' , style: textTheme.titleMedium!.copyWith(
                color: AppThem.wihte
              ),)],
            ),
          ],
        ),
      ),
    );
    ;
  }
}
