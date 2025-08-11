import 'package:event_app/app_them.dart';
import 'package:event_app/models/cotegery_models.dart';
import 'package:event_app/providers/evenrs_providers.dart';
import 'package:event_app/providers/setiings_providers.dart';
import 'package:event_app/providers/user_provider.dart';
import 'package:event_app/tabs/home/tab_itam.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeHeader extends StatefulWidget {



  @override
  State<HomeHeader> createState() => _HomeHeaderState();
}

class _HomeHeaderState extends State<HomeHeader> {
   
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
     EvenrsProviders evenrsProviders =  Provider.of<EvenrsProviders>(context);
       SetiingsProviders settingsProviders = Provider.of<SetiingsProviders>(context);
    TextTheme textTheme = Theme.of(context).textTheme;
    return Container(
      decoration: BoxDecoration(
        color: settingsProviders.isDarkMode
            ? AppThem.backgroundDark
            : AppThem.primaryColor,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      padding: EdgeInsets.only(left: 16, bottom: 16),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Welcome Back ✨', style: textTheme.titleSmall),
            Text(Provider.of<UserProvider>(context).currentUser!.name, style: textTheme.headlineMedium),
            SizedBox(height: 16),
            DefaultTabController(
              length: CotegeryModels.Cotegerys.length + 1,
              child: TabBar(
                onTap: (index) {
                  if (currentIndex == index) return;
                  currentIndex = index;
                  CotegeryModels? selectedCotegery =
                      currentIndex == 0
                          ? null
                          : CotegeryModels.Cotegerys[currentIndex - 1];
                          evenrsProviders.fliterEvents(selectedCotegery);
                  setState(() {});
                },
                isScrollable: true,
                indicatorColor: Colors.transparent,
                dividerColor: Colors.transparent,
                tabAlignment: TabAlignment.start,
                labelPadding: EdgeInsets.only(right: 5),
                tabs: [
                  TabItam(
                    icon: Icons.ac_unit,
                    isSelected: currentIndex == 0,
                    label: 'All',
                    isSelectedForrgrounColor: settingsProviders.isDarkMode ? AppThem.wihte : AppThem.primaryColor,
                    selectedBackGroundColor: settingsProviders.isDarkMode ?
                          AppThem.primaryColor : AppThem.wihte,
                    unSelectedForrgrounColor: AppThem.wihte,
                  ),

                  ...CotegeryModels.Cotegerys.map(
                    (Cotegery) => TabItam(
                      icon: Cotegery.icon,
                      isSelected:
                          currentIndex ==
                          CotegeryModels.Cotegerys.indexOf(Cotegery) + 1,
                      label: Cotegery.name,
                      isSelectedForrgrounColor: settingsProviders.isDarkMode ? AppThem.wihte : AppThem.primaryColor,
                      selectedBackGroundColor: settingsProviders.isDarkMode ?
                          AppThem.primaryColor : AppThem.wihte,
                      unSelectedForrgrounColor: AppThem.wihte,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
