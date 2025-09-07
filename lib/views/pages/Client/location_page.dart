import 'package:flutter/material.dart';
import 'package:jibly/constants/app_colors.dart';
import 'package:jibly/constants/ktext_styles.dart';
import 'package:jibly/views/widgets/button_widget.dart';

class LocationPage extends StatefulWidget {
  const LocationPage({super.key});

  @override
  State<LocationPage> createState() => _LocationPageState();
}

class _LocationPageState extends State<LocationPage> {
  int selectedOffer = 0;
  @override
  Widget build(BuildContext context) {
    List<List<dynamic>> offers = [
      [Icons.flash_on_outlined, "Priority", "Delivered directly to you"],
      [Icons.access_time, "Standard", "20-30 min"],
      [Icons.calendar_today, "Schedule", "Choose a time"],
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Icon(
            Icons.navigation,
            color: AppColors.whiteColor,
            size: 28,
          ),
          title: Padding(
            padding: const EdgeInsets.only(left: 10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("From", style: KtextStyles.dashboardHead),
                Text(
                  "1532 Rue Saint-Laurent, Montreal",
                  style: KtextStyles.bodyRegular,
                ),
              ],
            ),
          ),
          trailing: Icon(
            Icons.arrow_forward_ios,
            size: 20,
            color: AppColors.whiteColor,
          ),
        ),
        SizedBox(height: 10),
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Icon(Icons.person, color: AppColors.whiteColor, size: 28),
          title: Padding(
            padding: const EdgeInsets.only(left: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("To", style: KtextStyles.dashboardHead),
                Text("Add delivery note", style: KtextStyles.bodyRegular),
              ],
            ),
          ),
          trailing: Icon(
            Icons.arrow_forward_ios,
            size: 20,
            color: AppColors.whiteColor,
          ),
        ),
        SizedBox(height: 30),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Delivery Time", style: KtextStyles.dashboardHead),
            Text("20-30 min", style: KtextStyles.dashboardHead),
          ],
        ),
        SizedBox(height: 20),
        Column(
          spacing: 15,
          children: List.generate(
            offers.length,
            (index) => GestureDetector(
              onTap: () => setState(() {
                selectedOffer = index;
              }),
              child: Container(
                decoration: selectedOffer == index
                    ? // TODO: inhance the style of selected offer
                      BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: AppColors.whiteColor.withOpacity(0.2),
                          width: 1,
                        ),
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            // to be adjusted
                            Color.fromARGB(255, 70, 33, 234),
                            Color(0xFF38FFFF).withOpacity(0),
                          ],
                          stops: [0, 1],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Color(0xFF51D6F3).withOpacity(0.2),
                            blurRadius: 1,
                            offset: Offset(0, 0),
                            spreadRadius: 1,
                          ),
                        ],
                      )
                    : BoxDecoration(
                        color: AppColors.blackColor.withOpacity(0.5),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: AppColors.whiteColor.withOpacity(0.2),
                          width: 1,
                        ),
                      ),
                child: ListTile(
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 5,
                  ),
                  leading: Icon(
                    offers.elementAt(index)[0],
                    color: selectedOffer == index
                        ? Color.fromARGB(147, 56, 255, 255)
                        : AppColors.whiteColor,
                    size: 28,
                  ),
                  title: Padding(
                    padding: const EdgeInsets.only(left: 10.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          offers.elementAt(index)[1],
                          style: KtextStyles.bodyEmphasized,
                        ),
                        SizedBox(height: 5),
                        Text(
                          offers.elementAt(index)[2],
                          style: KtextStyles.fontNoteRegular,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: 50,),
        ButtonWidget(text: "Find someone", onPressed: () {}),
      ],
    );
  }
}
