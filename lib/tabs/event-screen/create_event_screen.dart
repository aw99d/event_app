import 'package:event_app/app_them.dart';
import 'package:event_app/models/cotegery_models.dart';
import 'package:event_app/tabs/home/tab_itam.dart';
import 'package:event_app/widgets/defualt_elevated_button.dart';
import 'package:event_app/widgets/defualt_text_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CreateEventScreen extends StatefulWidget {
  static const String routeName = 'event-screen';

  @override
  State<CreateEventScreen> createState() => _CreateEventScreenState();
}

class _CreateEventScreenState extends State<CreateEventScreen> {
  int currentIndex = 0;

  TextEditingController titleEditingController = TextEditingController();
  TextEditingController descriptionEditingController = TextEditingController();
  GlobalKey<FormState>  formkey = GlobalKey<FormState>(); 

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: Text('Creat Event')),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Image.asset(
                'assets/image/sport.png',
                height: MediaQuery.sizeOf(context).height * 0.23,
                 width: double.infinity,
                fit: BoxFit.fill,
               
              ),
            ),
            SizedBox(height: 16),
            DefaultTabController(
              length: CotegeryModels.Cotegerys.length,
              child: TabBar(
                isScrollable: true,
                indicatorColor: Colors.transparent,
                dividerColor: Colors.transparent,
                tabAlignment: TabAlignment.start,
                labelPadding: EdgeInsets.only(right: 5),
                padding: EdgeInsets.only(right: 16),
                onTap: (index) {
                  if (currentIndex == index) return;
                  currentIndex = index;
                  setState(() {});
                },
                tabs:
                    CotegeryModels.Cotegerys.map(
                      (cotegery) => TabItam(
                        icon: cotegery.icon,
                        isSelected:
                            currentIndex ==
                            CotegeryModels.Cotegerys.indexOf(cotegery),
                        label: cotegery.name,
                        isSelectedForrgrounColor: AppThem.wihte,
                        selectedBackGroundColor: AppThem.primaryColor,
                        unSelectedForrgrounColor: AppThem.primaryColor,
                      ),
                    ).toList(),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: formkey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Tile',
                      style: textTheme.titleMedium!.copyWith(
                        color: AppThem.black,
                        fontWeight: FontWeight.w500,
                      ),
                      
                    ),
                    SizedBox(height: 8),
                    DefualtTextForm(
                      hintText: 'Event Tile',
                      prefixIconImageName: 'title',
                      controller: titleEditingController,
                       volditer: (vaule){
                        if(vaule == null || vaule.isEmpty){
                          return 'Title is  Empty';

                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 16),
                
                    Text(
                      'Description',
                      style: textTheme.titleMedium!.copyWith(
                        color: AppThem.black,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 8),
                    DefualtTextForm(
                      hintText: 'Event Description',
                      controller: descriptionEditingController,
                      volditer: (vaule){
                        if(vaule == null || vaule.isEmpty){
                          return 'Title is  Empty';

                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 16),
                
                    Row(
                      children: [
                        SvgPicture.asset('assets/icons/Calendar_Days.svg'),
                        SizedBox(width: 8),
                        Text(
                          'Calendar',
                          style: textTheme.titleMedium!.copyWith(
                            color: AppThem.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Spacer(),
                        InkWell(
                          onTap: () async {
                            DateTime? data = await showDatePicker(
                              context: context,
                              firstDate: DateTime.now(),
                              lastDate: DateTime.now().add(Duration(days: 365)),
                              initialEntryMode: DatePickerEntryMode.calendarOnly,
                            );
                          },
                
                          child: Text(
                            'Choose Date',
                            style: textTheme.titleSmall!.copyWith(
                              color: AppThem.primaryColor,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                
                    SizedBox(height: 16),
                
                    Row(
                      children: [
                        SvgPicture.asset('assets/icons/Clock.svg'),
                        SizedBox(width: 8),
                        Text(
                          'Event Time',
                          style: textTheme.titleMedium!.copyWith(
                            color: AppThem.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Spacer(),
                        InkWell(
                          onTap: () async {
                            TimeOfDay? time = await showTimePicker(
                              context: context,
                              initialTime: TimeOfDay.now(),
                            );
                          },
                          child: Text(
                            'Choose Time',
                            style: textTheme.titleSmall!.copyWith(
                              color: AppThem.primaryColor,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 24),
                
                    DefualtElevatedButton(
                      label: 'Add Event',
                      onPressed: createEvent,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void createEvent() {
    if(formkey.currentState!.validate()){}
  }
}
