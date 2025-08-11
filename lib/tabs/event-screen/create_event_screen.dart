import 'package:event_app/app_them.dart';
import 'package:event_app/firebase-serviec.dart';
import 'package:event_app/models/cotegery_models.dart';
import 'package:event_app/models/event_model.dart';
import 'package:event_app/providers/setiings_providers.dart';
import 'package:event_app/tabs/home/tab_itam.dart';
import 'package:event_app/ui_utils.dart';
import 'package:event_app/widgets/defualt_elevated_button.dart';
import 'package:event_app/widgets/defualt_text_form.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class CreateEventScreen extends StatefulWidget {
  static const String routeName = 'event-screen';

  @override
  State<CreateEventScreen> createState() => _CreateEventScreenState();
}

class _CreateEventScreenState extends State<CreateEventScreen> {
  int currentIndex = 0;
  CotegeryModels selectedCotegeryModels = CotegeryModels.Cotegerys.first;

  TextEditingController titleEditingController = TextEditingController();
  TextEditingController descriptionEditingController = TextEditingController();
  GlobalKey<FormState> formkey = GlobalKey<FormState>();
  DateTime? selectedData;
  TimeOfDay? selectedTime;
  DateFormat dateFormat = DateFormat('d/M/yyyy');

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    SetiingsProviders settingsProviders = Provider.of<SetiingsProviders>(
      context,
    );
    return Scaffold(
      appBar: AppBar(title: Text('Creat Event')),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Image.asset(
                  'assets/image/${selectedCotegeryModels.imageName}.png',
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
                    selectedCotegeryModels =
                        CotegeryModels.Cotegerys[currentIndex];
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
                          isSelectedForrgrounColor:
                              settingsProviders.isDarkMode
                                  ? AppThem.black
                                  : AppThem.wihte,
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
                          color: settingsProviders.isDarkMode
                              ? AppThem.wihte
                              : AppThem.black,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 8),
                      DefualtTextForm(
                        hintText: 'Event Tile',
                        prefixIconImageName: 'title',
                        controller: titleEditingController,
                        volditer: (vaule) {
                          if (vaule == null || vaule.isEmpty) {
                            return 'Title is  Empty';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 16),

                      Text(
                        'Description',
                        style: textTheme.titleMedium!.copyWith(
                          color: settingsProviders.isDarkMode
                              ? AppThem.wihte
                              : AppThem.black,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 8),
                      DefualtTextForm(
                        hintText: 'Event Description',
                        controller: descriptionEditingController,
                        volditer: (vaule) {
                          if (vaule == null || vaule.isEmpty) {
                            return 'Title is  Empty';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 16),

                      Row(
                        children: [
                          SvgPicture.asset(
                            'assets/icons/Calendar_Days.svg',
                            colorFilter: ColorFilter.mode(
                              settingsProviders.isDarkMode
                                  ? AppThem.wihte
                                  : AppThem.black,
                              BlendMode.srcIn,
                            ),
                          ),
                          SizedBox(width: 8),
                          Text(
                            'Calendar',
                            style: textTheme.titleMedium!.copyWith(
                              color: settingsProviders.isDarkMode
                                  ? AppThem.wihte
                                  : AppThem.black,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Spacer(),
                          InkWell(
                            onTap: () async {
                              DateTime? date = await showDatePicker(
                                context: context,
                                firstDate: DateTime.now(),
                                lastDate: DateTime.now().add(
                                  Duration(days: 365),
                                ),
                                initialEntryMode:
                                    DatePickerEntryMode.calendarOnly,
                              );
                              if (date != null) {
                                selectedData = date;
                                setState(() {});
                              }
                            },

                            child: Text(
                              selectedData == null
                                  ? 'Choose Date'
                                  : dateFormat.format(selectedData!),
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
                          SvgPicture.asset('assets/icons/Clock.svg' ,  colorFilter: ColorFilter.mode(
                              settingsProviders.isDarkMode
                                  ? AppThem.wihte
                                  : AppThem.black,
                              BlendMode.srcIn,
                            ),),
                          SizedBox(width: 8),
                          Text(
                            'Event Time',
                            style: textTheme.titleMedium!.copyWith(
                              color: settingsProviders.isDarkMode
                                  ? AppThem.wihte
                                  : AppThem.black,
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

                              if (time != null) {
                                selectedTime = time;
                                setState(() {});
                              }
                            },
                            child: Text(
                              selectedTime == null
                                  ? 'Choose Time'
                                  : selectedTime!.format(context),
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
      ),
    );
  }

  void createEvent() {
    if (formkey.currentState!.validate() &&
        selectedData != null &&
        selectedTime != null) {}
    DateTime dateTime = DateTime(
      selectedData!.year,
      selectedData!.month,
      selectedData!.day,
      selectedTime!.hour,
      selectedTime!.minute,
    );

    EventModel event = EventModel(
      userId: FirebaseAuth.instance.currentUser!.uid,
      cotegery: selectedCotegeryModels,
      title: titleEditingController.text,
      dateTime: dateTime,
      description: descriptionEditingController.text,
    );
    FirebaseServiec.createEvent(event)
        .then((_) {
          Navigator.of(context).pop();
          UiUtils.showSuccessMessage('Event Create SucceddFully');
        })
        .catchError((_) {
          UiUtils.showErrorMessage('Faild to Create Event');
        });
  }
}
