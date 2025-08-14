import 'package:event_app/app_them.dart';
import 'package:event_app/auth/login.dart';
import 'package:event_app/introscreen/four_screen.dart';
import 'package:event_app/introscreen/three_screen.dart';
import 'package:event_app/introscreen/two_screen.dart';
import 'package:event_app/providers/setiings_providers.dart';
import 'package:event_app/widgets/defualt_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OneScreen extends StatefulWidget {
  static const String routeName = 'one_screen';


  @override
  State<OneScreen> createState() => _OneScreenState();
   
}

class _OneScreenState extends State<OneScreen> {
   List<Widget> screesns = [
    TwoScreen(),
    ThreeScreen(),
    FourScreen(),

  ];
  
  int currentPage = 0;

  PageController _controller = PageController();
 
  @override
  Widget build(BuildContext context) {
      SetiingsProviders settingsProviders = Provider.of<SetiingsProviders>(
      context, listen: false,
    );
       TextTheme textTheme = Theme.of(context).textTheme;
     return Container(
      padding: EdgeInsets.only(top: 20),
      color:
          settingsProviders.isDarkMode
              ? AppThem.backgroundDark
              : AppThem.backgroundLight,
      child: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.asset('assets/image/intro_logo.png'),

            SizedBox(height: 20),

            Expanded(
              child: PageView(
                controller: _controller,
                onPageChanged: (index) {
                  setState(() {
                    currentPage = index;
                  });
                },
                physics: NeverScrollableScrollPhysics(),
                children: screesns,
              ),
            ),
            Container(
              padding: EdgeInsets.only(bottom: 20),
              child: Column(

                children: [
                  
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      currentPage > 0
                          ? TextButton(
                            style: TextButton.styleFrom(
                              overlayColor: Colors.transparent,
                              foregroundColor: Colors.transparent,
                            ),
                            onPressed: () {
                              _controller.previousPage(
                                duration: Duration(milliseconds: 400),
                                curve: Curves.easeInOut,
                              );
                            },
                            child: Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                color: AppThem.primaryColor.withOpacity(0.2),
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: Icon(
                                  Icons.arrow_back_ios,
                                  color: AppThem.primaryColor,
                                  size: 25,
                                ),
                              ),
                            ),
                          )
                          : SizedBox(width: 36),

                      currentPage > 0
                          ? SmoothPageIndicator(
                            controller: _controller,
                            count: 3,
                            effect: WormEffect(
                              spacing: 10,
                              dotColor: Colors.black,
                              activeDotColor: AppThem.primaryColor,
                            ),
                            onDotClicked:
                                (index) => _controller.animateToPage(
                                  index,
                                  duration: Duration(milliseconds: 100),
                                  curve: Curves.easeInOut,
                                ),
                          )
                          : SizedBox(),
                      currentPage < 2 ?
                       TextButton(
                            style: TextButton.styleFrom(
                              overlayColor: Colors.transparent,
                              foregroundColor: Colors.transparent,
                            ),
                            onPressed: () {
                              _controller.nextPage(
                                duration: Duration(milliseconds: 400),
                                curve: Curves.easeInOut,
                              );
                            },
                            child: Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                color: AppThem.primaryColor.withOpacity(0.2),
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: Icon(
                                  Icons.arrow_forward_ios,
                                  color: AppThem.primaryColor,
                                  size: 20,
                                ),
                              ),
                            ),
                          ):
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 10),
                         
                         
                            child: TextButton(onPressed: (){
                              Navigator.of(context).pushReplacementNamed(
                                LoginScreen.routeName,
                              );
                            }, child: Text('finish' ,
                              style: textTheme.titleLarge!.copyWith(
                                color: AppThem.primaryColor,
                                fontWeight: FontWeight.bold,
                              )),)
                          )

                          
                          
                      
                    ],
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
