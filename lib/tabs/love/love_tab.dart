import 'package:event_app/widgets/defualt_text_form.dart';
import 'package:event_app/widgets/event_item.dart';
import 'package:flutter/material.dart';

class LoveTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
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

          // Expanded(
          //   child: ListView.separated(
          //     padding: EdgeInsets.symmetric(horizontal: 16),
          //     itemBuilder: (_, index) => EventItem(),
          //     separatorBuilder: (_, _) => SizedBox(height: 16),
          //     itemCount: 15,
          //   ),
          // ),
        ],
      ),
    );
  }
}
