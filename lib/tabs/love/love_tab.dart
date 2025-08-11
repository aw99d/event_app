import 'package:event_app/providers/evenrs_providers.dart';
import 'package:event_app/providers/user_provider.dart';
import 'package:event_app/widgets/defualt_text_form.dart';
import 'package:event_app/widgets/event_item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoveTab extends StatefulWidget {

  @override
  State<LoveTab> createState() => _LoveTabState();
}

class _LoveTabState extends State<LoveTab> {
    late EvenrsProviders evenrsProviders;

    @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_){
      List<String> favIds = Provider.of<UserProvider>(context , listen: false).currentUser!.favouriteIds;
    evenrsProviders.filterFavouriteEvents(favIds);
    });

  }
 

  @override
  Widget build(BuildContext context) {
evenrsProviders = Provider.of<EvenrsProviders>(context);
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: DefualtTextForm(
              hintText: 'Seacrh For Event',
              prefixIconImageName: 'search',
              onChanged: (query){},
            ),
          ),

          SizedBox(height: 16),

          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 16),
              itemBuilder: (_, index) => EventItem(evenrsProviders.favouriteEvents[index]),
              separatorBuilder: (_, _) => SizedBox(height: 16),
              itemCount:evenrsProviders.favouriteEvents.length,
            ),
          ),
        ],
      ),
    );
  }
}
