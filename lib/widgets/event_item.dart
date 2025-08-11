import 'package:event_app/app_them.dart';
import 'package:event_app/models/event_model.dart';
import 'package:event_app/providers/evenrs_providers.dart';
import 'package:event_app/providers/setiings_providers.dart';
import 'package:event_app/providers/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class EventItem extends StatelessWidget {

  EventModel eventModel;
  EventItem(this.eventModel);
  @override
  Widget build(BuildContext context) {
    UserProvider userProvider = Provider.of<UserProvider>(context);
      SetiingsProviders settingsProviders = Provider.of<SetiingsProviders>(context);
   bool isFov =  userProvider.checkEvent(eventModel.id);
    Size screenSize = MediaQuery.sizeOf(context);
    TextTheme textTheme = Theme.of(context).textTheme;
    return Container(
          decoration: BoxDecoration(border: settingsProviders.isDarkMode ? Border.all(color: AppThem.primaryColor) : null),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
      
            child: Image.asset(
              'assets/image/${eventModel.cotegery.imageName}.png',
              height: screenSize.height * 0.23,
              width: double.infinity,
              fit: BoxFit.fill,
            ),
          ),
          Container(
            margin: EdgeInsets.all(6),
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: settingsProviders.isDarkMode ? AppThem.backgroundDark : AppThem.wihte,
              borderRadius: BorderRadius.circular(8),
            ),
      
            child: Column(
              children: [
                Text(
                  '${eventModel.dateTime.day}',
                  style: textTheme.labelLarge!.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppThem.primaryColor,
                  ),
                ),
                Text(
                 DateFormat('MMM').format(eventModel.dateTime),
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
                color: settingsProviders.isDarkMode ? AppThem.backgroundDark : AppThem.wihte,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      '${eventModel.title} ',
                      style: textTheme.titleSmall!.copyWith(
                        color:settingsProviders.isDarkMode ? AppThem.wihte : AppThem.black,
                    
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                     
                    ),
                  ),
      
                  SizedBox(width: 8,),
      
      
        
      
                  InkWell(
                    onTap: () {
                      if(isFov){
                      userProvider.removeFovourite(eventModel.id);
                      Provider.of<EvenrsProviders>(context , listen: false).filterFavouriteEvents(userProvider.currentUser!.favouriteIds);
                      }else{
                        userProvider.updateFovourite(eventModel.id);
                        
                      }
                    },
                    child: Icon(
                      isFov ? Icons.favorite_rounded :Icons.favorite_border_outlined,
                      size: 24,
                      color: AppThem.primaryColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
