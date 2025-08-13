import 'package:event_app/app_them.dart';
import 'package:event_app/firebase-serviec.dart';
import 'package:event_app/models/cotegery_models.dart';
import 'package:event_app/models/event_model.dart';
import 'package:event_app/providers/evenrs_providers.dart';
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

class UpdateEvent extends StatefulWidget {
  static const String routeName = 'event-edet-screen';
  final EventModel? eventModel;
  UpdateEvent({this.eventModel});

  late CotegeryModels selectedCotegeryModels;

  @override
  State<UpdateEvent> createState() => _UpdateEventScreenState();
}

class _UpdateEventScreenState extends State<UpdateEvent> {
  int currentIndex = 0;
  CotegeryModels selectedCotegeryModels = CotegeryModels.Cotegerys.first;

  TextEditingController titleEditingController = TextEditingController();
  TextEditingController descriptionEditingController = TextEditingController();
  GlobalKey<FormState> formkey = GlobalKey<FormState>();
  DateTime? selectedData;
  TimeOfDay? selectedTime;
  DateFormat dateFormat = DateFormat('d/M/yyyy');

  @override
  void initState() {
    super.initState();

    selectedCotegeryModels = widget.eventModel!.cotegery;
    currentIndex = CotegeryModels.Cotegerys.indexOf(selectedCotegeryModels);

    titleEditingController.text = widget.eventModel!.title;
    descriptionEditingController.text = widget.eventModel!.description;
  }

  @override
  Widget build(BuildContext context) {
    EvenrsProviders evenrsProviders = Provider.of<EvenrsProviders>(
      context,
      listen: false,
    );
    TextTheme textTheme = Theme.of(context).textTheme;
    SetiingsProviders settingsProviders = Provider.of<SetiingsProviders>(
      context,
    );
    return Scaffold(
      appBar: AppBar(
        title: Text('Update Event'),
        actions: [
          IconButton(
            icon: Icon(Icons.delete, color: Colors.red),
            onPressed: () {
              evenrsProviders = Provider.of<EvenrsProviders>(
                context,
                listen: false,
              );

              evenrsProviders
                  .deleteEvent(widget.eventModel!.id!)
                  .then((_) {
                    Navigator.of(context).pop();
                    UiUtils.showSuccessMessage('Event deleted successfully');
                  })
                  .catchError((_) {
                    UiUtils.showErrorMessage('Failed to delete event');
                  });
            },
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Image.asset(
                  'assets/image/${widget.eventModel!.cotegery.imageName}.png',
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
                    selectedCotegeryModels = CotegeryModels.Cotegerys[index];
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
                          color:
                              settingsProviders.isDarkMode
                                  ? AppThem.wihte
                                  : AppThem.black,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 8),
                      DefualtTextForm(
                        hintText: widget.eventModel!.title,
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
                          color:
                              settingsProviders.isDarkMode
                                  ? AppThem.wihte
                                  : AppThem.black,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 8),
                      DefualtTextForm(
                        hintText: widget.eventModel!.description,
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
                              color:
                                  settingsProviders.isDarkMode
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
                                  ? (widget.eventModel != null
                                      ? dateFormat.format(
                                        widget.eventModel!.dateTime,
                                      )
                                      : 'Choose Date')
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
                          SvgPicture.asset(
                            'assets/icons/Clock.svg',
                            colorFilter: ColorFilter.mode(
                              settingsProviders.isDarkMode
                                  ? AppThem.wihte
                                  : AppThem.black,
                              BlendMode.srcIn,
                            ),
                          ),
                          SizedBox(width: 8),
                          Text(
                            'Event Time',
                            style: textTheme.titleMedium!.copyWith(
                              color:
                                  settingsProviders.isDarkMode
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
                                  ? (widget.eventModel != null
                                      ? TimeOfDay(
                                        hour: widget.eventModel!.dateTime.hour,
                                        minute:
                                            widget.eventModel!.dateTime.minute,
                                      ).format(context)
                                      : 'Choose Time')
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
                        label: 'Update Event',
                        onPressed: updateEventHandler,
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

  void updateEventHandler() {
    final evenrsProviders = Provider.of<EvenrsProviders>(
      context,
      listen: false,
    );

    // إذا ما اختار تاريخ جديد، استخدم التاريخ القديم
    final DateTime finalDate = selectedData ?? widget.eventModel!.dateTime;
    final TimeOfDay finalTime =
        selectedTime ??
        TimeOfDay(
          hour: widget.eventModel!.dateTime.hour,
          minute: widget.eventModel!.dateTime.minute,
        );

    DateTime dateTime = DateTime(
      finalDate.year,
      finalDate.month,
      finalDate.day,
      finalTime.hour,
      finalTime.minute,
    );

    EventModel event = EventModel(
      id: widget.eventModel!.id,
      userId: FirebaseAuth.instance.currentUser!.uid,
      cotegery: selectedCotegeryModels,
      title:
          titleEditingController.text.isEmpty
              ? widget.eventModel!.title
              : titleEditingController.text,
      dateTime: dateTime,
      description:
          descriptionEditingController.text.isEmpty
              ? widget.eventModel!.description
              : descriptionEditingController.text,
    );

    evenrsProviders
        .updateEvent(event)
        .then((_) {
          Navigator.of(context).pop();
          UiUtils.showSuccessMessage('Event updated successfully');
        })
        .catchError((_) {
          UiUtils.showErrorMessage('Failed to update event');
        });
  }
}
