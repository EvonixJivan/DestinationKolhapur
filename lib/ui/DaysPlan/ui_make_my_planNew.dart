import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:kolhapur_tourism/util/analytics_GA4.dart';
import 'package:kolhapur_tourism/util/app_util_config.dart';
import 'package:kolhapur_tourism/util/network_util.dart';

import '../../util/app_util.dart';

class MakeMyPlan extends StatefulWidget {
  const MakeMyPlan({Key? key}) : super(key: key);

  @override
  State<MakeMyPlan> createState() => _MakeMyPlanState();
}

class _MakeMyPlanState extends State<MakeMyPlan> {
  bool radhanagari_dam = false;
  bool tilari_dam = false;
  bool patgaon_dam = false;
  bool kalammwadi_dam = false;
  bool ambabai_temp = false;
  bool jyotiba_tem = false;
  bool nursinhwadi_temp = false;
  bool mardani_khel = false;
  bool gondhali = false;
  bool dhanagari_dhol = false;
  bool sasan_kati = false;
  bool halagi = false;
  bool powad = false;
  bool lezim = false;

  bool selected_dam = false;
  bool selected_edu = false;
  bool selected_hand = false;
  bool selected_agro = false;
  bool selected_advsport = false;
  bool selected_muse = false;
  bool selected_indloc = false;
  bool selected_shopdes = false;
  bool selected_bio = false;
  bool selected_park = false;
  bool selected_rel = false;
  bool selected_heri = false;
  bool selected_food = false;
  bool selected_cul = false;

  final NetworkUtil _networkUtil = NetworkUtil();
  List<ClassList> categoryList = List.empty(growable: true);

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getCategoryList();
  }
  @override
  Widget build(BuildContext context) {
    return  SafeArea(
        top: false,
        bottom: true,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'Make My Plan',
            textAlign: TextAlign.left,
            style: TextStyle(
                color: AppColors.title_Challenge_for_kids,
                fontFamily: 'segoe-ui',
                fontWeight: FontWeight.w600,
                fontSize: 18,
                letterSpacing: 0.9),
          ),
          leading: IconButton(
            icon: Icon(FontAwesomeIcons.chevronLeft,
                color: AppColors.hometextColor, size: 18),
            onPressed: () => Navigator.of(context).pop(),
          ),
          centerTitle: true,
          bottom: PreferredSize(
              preferredSize: const Size.fromHeight(4.0),
              child: Container(
                color: AppColors.btnPinkColor,
                height: 4.0,
              )),
          backgroundColor: AppColors.btnTextColor,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 100),
            child: Container(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Plan your own trip',
                    style: TextStyle(
                        fontFamily: 'segoe-ui',
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.32,
                        color: AppColors.textColor),
                    textAlign: TextAlign.left,
                  ),
                  const SizedBox(
                    height: 17,
                  ),
                  Text(
                    'Select Category',
                    style: TextStyle(
                        fontFamily: 'segoe-ui',
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.greyAccountTextColor1),
                    textAlign: TextAlign.left,
                  ),
                  const SizedBox(
                    height: 17,
                  ),
                  Wrap(
                    children: [
                      FilterChip(
                        checkmarkColor: Colors.white,
                        label: const Text(
                          'Dams/Water Bodies Destination',
                          textAlign: TextAlign.left,
                        ),
                        labelStyle: TextStyle(
                            fontFamily: 'segoe-ui',
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: selected_dam
                                ? AppColors.btnTextColor
                                : AppColors.textColor),
                        selected: selected_dam,
                        onSelected: (bool value) {
                          selected_dam = value;
      
                          setState(() {});
                        },
                        selectedColor: AppColors.btnPinkColor,
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      FilterChip(
                        checkmarkColor: Colors.white,
                        label: const Text(
                          'Educational Tourism',
                          textAlign: TextAlign.left,
                        ),
                        labelStyle: TextStyle(
                            fontFamily: 'segoe-ui',
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: selected_edu
                                ? AppColors.btnTextColor
                                : AppColors.textColor),
                        selected: selected_edu,
                        onSelected: (bool value) {
                          selected_edu = value;
      
                          setState(() {});
                        },
                        selectedColor: AppColors.btnPinkColor,
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      FilterChip(
                        checkmarkColor: Colors.white,
                        label: const Text(
                          'Handicraft Places',
                          textAlign: TextAlign.left,
                        ),
                        labelStyle: TextStyle(
                            fontFamily: 'segoe-ui',
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: selected_hand
                                ? AppColors.btnTextColor
                                : AppColors.textColor),
                        selected: selected_hand,
                        onSelected: (bool value) {
                          selected_hand = value;
      
                          setState(() {});
                        },
                        selectedColor: AppColors.btnPinkColor,
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      FilterChip(
                        checkmarkColor: Colors.white,
                        label: const Text(
                          'Agro/Rural Tourism',
                          textAlign: TextAlign.left,
                        ),
                        labelStyle: TextStyle(
                            fontFamily: 'segoe-ui',
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: selected_agro
                                ? AppColors.btnTextColor
                                : AppColors.textColor),
                        selected: selected_agro,
                        onSelected: (bool value) {
                          selected_agro = value;
      
                          setState(() {});
                        },
                        selectedColor: AppColors.btnPinkColor,
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      FilterChip(
                        checkmarkColor: Colors.white,
                        label: const Text(
                          'Adventure Sports',
                          textAlign: TextAlign.left,
                        ),
                        labelStyle: TextStyle(
                            fontFamily: 'segoe-ui',
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: selected_advsport
                                ? AppColors.btnTextColor
                                : AppColors.textColor),
                        selected: selected_advsport,
                        onSelected: (bool value) {
                          selected_advsport = value;
      
                          setState(() {});
                        },
                        selectedColor: AppColors.btnPinkColor,
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      FilterChip(
                        checkmarkColor: Colors.white,
                        label: const Text(
                          'Museums',
                          textAlign: TextAlign.left,
                        ),
                        labelStyle: TextStyle(
                            fontFamily: 'segoe-ui',
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: selected_muse
                                ? AppColors.btnTextColor
                                : AppColors.textColor),
                        selected: selected_muse,
                        onSelected: (bool value) {
                          selected_muse = value;
      
                          setState(() {});
                        },
                        selectedColor: AppColors.btnPinkColor,
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      FilterChip(
                        checkmarkColor: Colors.white,
                        label: const Text(
                          'Industrial Locations',
                          textAlign: TextAlign.left,
                        ),
                        labelStyle: TextStyle(
                            fontFamily: 'segoe-ui',
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: selected_indloc
                                ? AppColors.btnTextColor
                                : AppColors.textColor),
                        selected: selected_indloc,
                        onSelected: (bool value) {
                          selected_indloc = value;
                          setState(() {});
                        },
                        selectedColor: AppColors.btnPinkColor,
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      FilterChip(
                        checkmarkColor: Colors.white,
                        label: const Text(
                          'Shopping Destination',
                          textAlign: TextAlign.left,
                        ),
                        labelStyle: TextStyle(
                            fontFamily: 'segoe-ui',
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: selected_shopdes
                                ? AppColors.btnTextColor
                                : AppColors.textColor),
                        selected: selected_shopdes,
                        onSelected: (bool value) {
                          selected_shopdes = value;
      
                          setState(() {});
                        },
                        selectedColor: AppColors.btnPinkColor,
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      FilterChip(
                        checkmarkColor: Colors.white,
                        label: const Text(
                          'Bio Diversity/ National Park/ Forest',
                          textAlign: TextAlign.left,
                        ),
                        labelStyle: TextStyle(
                            fontFamily: 'segoe-ui',
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: selected_bio
                                ? AppColors.btnTextColor
                                : AppColors.textColor),
                        selected: selected_bio,
                        onSelected: (bool value) {
                          selected_bio = value;
      
                          setState(() {});
                        },
                        selectedColor: AppColors.btnPinkColor,
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      FilterChip(
                        checkmarkColor: Colors.white,
                        label: const Text(
                          'Parks And Gardens',
                          textAlign: TextAlign.left,
                        ),
                        labelStyle: TextStyle(
                            fontFamily: 'segoe-ui',
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: selected_park
                                ? AppColors.btnTextColor
                                : AppColors.textColor),
                        selected: selected_park,
                        onSelected: (bool value) {
                          selected_park = value;
      
                          setState(() {});
                        },
                        selectedColor: AppColors.btnPinkColor,
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      FilterChip(
                        checkmarkColor: Colors.white,
                        label: const Text(
                          'Religious Tourism',
                          textAlign: TextAlign.left,
                        ),
                        labelStyle: TextStyle(
                            fontFamily: 'segoe-ui',
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: selected_rel
                                ? AppColors.btnTextColor
                                : AppColors.textColor),
                        selected: selected_rel,
                        onSelected: (bool value) {
                          selected_rel = value;
      
                          setState(() {});
                        },
                        selectedColor: AppColors.btnPinkColor,
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      FilterChip(
                        checkmarkColor: Colors.white,
                        label: const Text(
                          'Heritage/History',
                          textAlign: TextAlign.left,
                        ),
                        labelStyle: TextStyle(
                            fontFamily: 'segoe-ui',
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: selected_heri
                                ? AppColors.btnTextColor
                                : AppColors.textColor),
                        selected: selected_heri,
                        onSelected: (bool value) {
                          selected_heri = value;
      
                          setState(() {});
                        },
                        selectedColor: AppColors.btnPinkColor,
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      FilterChip(
                        checkmarkColor: Colors.white,
                        label: const Text(
                          'Food Experience',
                          textAlign: TextAlign.left,
                        ),
                        labelStyle: TextStyle(
                            fontFamily: 'segoe-ui',
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: selected_food
                                ? AppColors.btnTextColor
                                : AppColors.textColor),
                        selected: selected_food,
                        onSelected: (bool value) {
                          selected_food = value;
      
                          setState(() {});
                        },
                        selectedColor: AppColors.btnPinkColor,
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      FilterChip(
                        checkmarkColor: Colors.white,
                        label: const Text(
                          'Cultural Program',
                          textAlign: TextAlign.left,
                        ),
                        labelStyle: TextStyle(
                            fontFamily: 'segoe-ui',
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: selected_cul
                                ? AppColors.btnTextColor
                                : AppColors.textColor),
                        selected: selected_cul,
                        onSelected: (bool value) {
                          selected_cul = value;
      
                          setState(() {});
                        },
                        selectedColor: AppColors.btnPinkColor,
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 23,
                  ),
                  const Divider(
                    color: Color(0xFF707070),
                    height: 1.0,
                    thickness: 0.2,
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Row(
                    children: [
                      Image.asset(AppAssetsConstants.dams,
                          height: 18, width: 19, color: Colors.black),
                      const SizedBox(
                        width: 5,
                      ),
                      Text(
                        'Dam/Water Bodies Destination',
                        style: TextStyle(
                            fontFamily: 'segoe-ui',
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.greyAccountTextColor1),
                        textAlign: TextAlign.left,
                      )
                    ],
                  ),
                  const SizedBox(
                    width: 18,
                  ),
                  CheckboxListTile(
                    title: Text("Radhanagari Dam",
                        style: TextStyle(
                            fontFamily: 'segoe-ui',
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: AppColors.shoppingCartText,
                            letterSpacing: 0.28),
                        textAlign: TextAlign.left),
                    value: radhanagari_dam,
                    selected: false,
                    autofocus: false,
                    tristate: false,
                    activeColor: const Color(0xFFFFFFFF),
                    checkColor: const Color(0xFFB83058),
                    contentPadding: const EdgeInsets.all(0),
                    side: WidgetStateBorderSide.resolveWith(
                      (states) =>
                          const BorderSide(width: 1.0, color: Color(0xFFB83058)),
                    ),
      
                    onChanged: (bool? value) {
                      setState(() {
                        radhanagari_dam = value!;
                      });
                    },
                    controlAffinity:
                        ListTileControlAffinity.leading, //  <-- leading Checkbox
                  ),
                  CheckboxListTile(
                    title: Text("Tilari Dam – Chandgad",
                        style: TextStyle(
                            fontFamily: 'segoe-ui',
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: AppColors.shoppingCartText,
                            letterSpacing: 0.28),
                        textAlign: TextAlign.left),
                    value: tilari_dam,
      
                    activeColor: const Color(0xFFCACACA),
                    checkColor: const Color(0xFFB83058),
                    contentPadding: const EdgeInsets.all(0),
                    side: WidgetStateBorderSide.resolveWith(
                      (states) =>
                          const BorderSide(width: 1.0, color: Color(0xFFE6E6E6)),
                    ),
      
                    onChanged: (bool? value) {
                      setState(() {
                        tilari_dam = value!;
                      });
                    },
                    controlAffinity:
                        ListTileControlAffinity.leading, //  <-- leading Checkbox
                  ),
                  CheckboxListTile(
                    title: Text("Patgaon Dam – Bhudargad",
                        style: TextStyle(
                            fontFamily: 'segoe-ui',
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: AppColors.shoppingCartText,
                            letterSpacing: 0.28),
                        textAlign: TextAlign.left),
                    value: patgaon_dam,
                    activeColor: const Color(0xFFCACACA),
                    checkColor: const Color(0xFFB83058),
                    contentPadding: const EdgeInsets.all(0),
                    side: WidgetStateBorderSide.resolveWith(
                      (states) =>
                          const BorderSide(width: 1.0, color: Color(0xFFE6E6E6)),
                    ),
      
                    onChanged: (bool? value) {
                      setState(() {
                        patgaon_dam = value!;
                      });
                    },
                    controlAffinity:
                        ListTileControlAffinity.leading, //  <-- leading Checkbox
                  ),
                  CheckboxListTile(
                      title: Text("Kalammawadi Dam",
                          style: TextStyle(
                              fontFamily: 'segoe-ui',
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: AppColors.shoppingCartText,
                              letterSpacing: 0.28),
                          textAlign: TextAlign.left),
                      value: kalammwadi_dam,
                      activeColor: const Color(0xFFCACACA),
                      checkColor: const Color(0xFFB83058),
                      contentPadding: const EdgeInsets.all(0),
                      side: WidgetStateBorderSide.resolveWith(
                        (states) =>
                            const BorderSide(width: 1.0, color: Color(0xFFE6E6E6)),
                      ),
                      onChanged: (bool? value) {
                        setState(() {
                          kalammwadi_dam = value!;
                        });
                      },
                      controlAffinity:
                          ListTileControlAffinity.leading //  <-- leading Checkbox
                      ),
                  const Divider(
                    color: Color(0xFF707070),
                    height: 1.0,
                    thickness: 0.2,
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Row(
                    children: [
                      Image.asset(AppAssetsConstants.temple,
                          height: 18, width: 19, color: Colors.black),
                      const SizedBox(
                        width: 5,
                      ),
                      Text(
                        'Religious Program',
                        style: TextStyle(
                            fontFamily: 'segoe-ui',
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.greyAccountTextColor1),
                        textAlign: TextAlign.left,
                      )
                    ],
                  ),
                  const SizedBox(
                    width: 18,
                  ),
                  CheckboxListTile(
                    title: Text("Ambabai Temple",
                        style: TextStyle(
                            fontFamily: 'segoe-ui',
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: AppColors.shoppingCartText,
                            letterSpacing: 0.28),
                        textAlign: TextAlign.left),
                    value: ambabai_temp,
                    activeColor: const Color(0xFFCACACA),
                    checkColor: const Color(0xFFB83058),
                    contentPadding: const EdgeInsets.all(0),
                    side: WidgetStateBorderSide.resolveWith(
                      (states) =>
                          const BorderSide(width: 1.0, color: Color(0xFFE6E6E6)),
                    ),
      
                    onChanged: (bool? value) {
                      setState(() {
                        ambabai_temp = value!;
                      });
                    },
                    controlAffinity:
                        ListTileControlAffinity.leading, //  <-- leading Checkbox
                  ),
                  CheckboxListTile(
                    title: Text("Jyotiba Temple",
                        style: TextStyle(
                            fontFamily: 'segoe-ui',
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: AppColors.shoppingCartText,
                            letterSpacing: 0.28),
                        textAlign: TextAlign.left),
                    value: jyotiba_tem,
                    activeColor: const Color(0xFFCACACA),
                    checkColor: const Color(0xFFB83058),
                    contentPadding: const EdgeInsets.all(0),
                    side: WidgetStateBorderSide.resolveWith(
                      (states) =>
                          const BorderSide(width: 1.0, color: Color(0xFFE6E6E6)),
                    ),
      
                    onChanged: (bool? value) {
                      setState(() {
                        jyotiba_tem = value!;
                      });
                    },
                    controlAffinity:
                        ListTileControlAffinity.leading, //  <-- leading Checkbox
                  ),
                  CheckboxListTile(
                    title: Text("Nursinhwadi Temple",
                        style: TextStyle(
                            fontFamily: 'segoe-ui',
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: AppColors.shoppingCartText,
                            letterSpacing: 0.28),
                        textAlign: TextAlign.left),
                    value: nursinhwadi_temp,
                    activeColor: const Color(0xFFCACACA),
                    checkColor: const Color(0xFFB83058),
                    contentPadding: const EdgeInsets.all(0),
                    side: WidgetStateBorderSide.resolveWith(
                      (states) =>
                          const BorderSide(width: 1.0, color: Color(0xFFE6E6E6)),
                    ),
      
                    onChanged: (bool? value) {
                      setState(() {
                        nursinhwadi_temp = value!;
                      });
                    },
                    controlAffinity:
                        ListTileControlAffinity.leading, //  <-- leading Checkbox
                  ),
                  const Divider(
                    color: Color(0xFF707070),
                    height: 1.0,
                    thickness: 0.2,
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Row(
                    children: [
                      Image.asset(AppAssetsConstants.cultural_events,
                          height: 18, width: 19, color: Colors.black),
                      const SizedBox(
                        width: 5,
                      ),
                      Text(
                        'Cultural Program',
                        style: TextStyle(
                            fontFamily: 'segoe-ui',
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.greyAccountTextColor1),
                        textAlign: TextAlign.left,
                      )
                    ],
                  ),
                  const SizedBox(
                    width: 18,
                  ),
                  CheckboxListTile(
                    title: Text("Mardani Khel",
                        style: TextStyle(
                            fontFamily: 'segoe-ui',
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: AppColors.shoppingCartText,
                            letterSpacing: 0.28),
                        textAlign: TextAlign.left),
                    value: mardani_khel,
                    activeColor: const Color(0xFFCACACA),
                    checkColor: const Color(0xFFB83058),
                    contentPadding: const EdgeInsets.all(0),
                    side: WidgetStateBorderSide.resolveWith(
                      (states) =>
                          const BorderSide(width: 1.0, color: Color(0xFFE6E6E6)),
                    ),
      
                    onChanged: (bool? value) {
                      setState(() {
                        mardani_khel = value!;
                      });
                    },
                    controlAffinity:
                        ListTileControlAffinity.leading, //  <-- leading Checkbox
                  ),
                  CheckboxListTile(
                    title: Text("Gondhali",
                        style: TextStyle(
                            fontFamily: 'segoe-ui',
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: AppColors.shoppingCartText,
                            letterSpacing: 0.28),
                        textAlign: TextAlign.left),
                    value: gondhali,
                    activeColor: const Color(0xFFCACACA),
                    checkColor: const Color(0xFFB83058),
                    contentPadding: const EdgeInsets.all(0),
                    side: WidgetStateBorderSide.resolveWith(
                      (states) =>
                          const BorderSide(width: 1.0, color: Color(0xFFE6E6E6)),
                    ),
                    onChanged: (bool? value) {
                      setState(() {
                        gondhali = value!;
                      });
                    },
                    controlAffinity:
                        ListTileControlAffinity.leading, //  <-- leading Checkbox
                  ),
                  CheckboxListTile(
                    title: Text("Dhanagari Dhol",
                        style: TextStyle(
                            fontFamily: 'segoe-ui',
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: AppColors.shoppingCartText,
                            letterSpacing: 0.28),
                        textAlign: TextAlign.left),
                    value: dhanagari_dhol,
                    activeColor: const Color(0xFFCACACA),
                    checkColor: const Color(0xFFB83058),
                    contentPadding: const EdgeInsets.all(0),
                    side: WidgetStateBorderSide.resolveWith(
                      (states) =>
                          const BorderSide(width: 1.0, color: Color(0xFFE6E6E6)),
                    ),
      
                    onChanged: (bool? value) {
                      setState(() {
                        dhanagari_dhol = value!;
                      });
                    },
                    controlAffinity:
                        ListTileControlAffinity.leading, //  <-- leading Checkbox
                  ),
                  CheckboxListTile(
                    title: Text("Sasan kati",
                        style: TextStyle(
                            fontFamily: 'segoe-ui',
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: AppColors.shoppingCartText,
                            letterSpacing: 0.28),
                        textAlign: TextAlign.left),
                    value: sasan_kati,
                    activeColor: const Color(0xFFCACACA),
                    checkColor: const Color(0xFFB83058),
                    contentPadding: const EdgeInsets.all(0),
                    side: WidgetStateBorderSide.resolveWith(
                      (states) =>
                          const BorderSide(width: 1.0, color: Color(0xFFE6E6E6)),
                    ),
      
                    onChanged: (bool? value) {
                      setState(() {
                        sasan_kati = value!;
                      });
                    },
                    controlAffinity:
                        ListTileControlAffinity.leading, //  <-- leading Checkbox
                  ),
                  CheckboxListTile(
                    title: Text("Halagi",
                        style: TextStyle(
                            fontFamily: 'segoe-ui',
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: AppColors.shoppingCartText,
                            letterSpacing: 0.28),
                        textAlign: TextAlign.left),
                    value: halagi,
                    activeColor: const Color(0xFFCACACA),
                    checkColor: const Color(0xFFB83058),
                    contentPadding: const EdgeInsets.all(0),
                    side: WidgetStateBorderSide.resolveWith(
                      (states) =>
                          const BorderSide(width: 1.0, color: Color(0xFFE6E6E6)),
                    ),
      
                    onChanged: (bool? value) {
                      setState(() {
                        halagi = value!;
                      });
                    },
                    controlAffinity:
                        ListTileControlAffinity.leading, //  <-- leading Checkbox
                  ),
                  CheckboxListTile(
                    title: Text("Powada",
                        style: TextStyle(
                            fontFamily: 'segoe-ui',
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: AppColors.shoppingCartText,
                            letterSpacing: 0.28),
                        textAlign: TextAlign.left),
                    value: powad,
                    activeColor: const Color(0xFFCACACA),
                    checkColor: const Color(0xFFB83058),
                    contentPadding: const EdgeInsets.all(0),
                    side: WidgetStateBorderSide.resolveWith(
                      (states) =>
                          const BorderSide(width: 1.0, color: Color(0xFFE6E6E6)),
                    ),
      
                    onChanged: (bool? value) {
                      setState(() {
                        powad = value!;
                      });
                    },
                    controlAffinity:
                        ListTileControlAffinity.leading, //  <-- leading Checkbox
                  ),
                  CheckboxListTile(
                    title: Text("Lezim",
                        style: TextStyle(
                            fontFamily: 'segoe-ui',
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: AppColors.shoppingCartText,
                            letterSpacing: 0.28),
                        textAlign: TextAlign.left),
                    value: lezim,
                    activeColor: const Color(0xFFCACACA),
                    checkColor: const Color(0xFFB83058),
                    contentPadding: const EdgeInsets.all(0),
                    side: WidgetStateBorderSide.resolveWith(
                      (states) =>
                          const BorderSide(width: 1.0, color: Color(0xFFE6E6E6)),
                    ),
      
                    onChanged: (bool? value) {
                      setState(() {
                        lezim = value!;
                      });
                    },
                    controlAffinity:
                        ListTileControlAffinity.leading, //  <-- leading Checkbox
                  ),
                  const SizedBox(
                    height: 40,
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        height: 42,
                        width: 337,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.btnPinkColor,
                              alignment: Alignment.center),
                          child: const Text(
                            'MAKE MY PLAN',
                            style: TextStyle(
                              letterSpacing: 0.8,
                              fontFamily: 'segoe-ui',
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                              color: Color(0xFFFFFFFF),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future getCategoryList() async {
    bool isOnline = await hasInternetConnection();
    if (isOnline) {
    
        
      try {
        print(' API Url:----> "');
        showLoader(context);
        _networkUtil.get(Uri.parse(categories)).then((dynamic res) {
          try {
            AppLog.showLog(res.toString());
            ClassListCallBack ClassApiCallBack =
            ClassListCallBack.fromJson(res);
            if (ClassApiCallBack.success != null) {
              if (ClassApiCallBack.success == "success") {
                Navigator.pop(context);
                setState(() {
                  categoryList = ClassApiCallBack.data;
                });
              } else {
                Fluttertoast.showToast(
                    msg: res['result'],
                    gravity: ToastGravity.CENTER,
                    toastLength: Toast.LENGTH_SHORT);
              }
            } else {
              Navigator.pop(context);
              print("False -------> ");
            }
          } catch (e) {
            AppLog.showLog("Error $e");
          }
        });
      } catch (ex) {
        AppLog.showLog("Error $ex");
        Navigator.pop(context);
      }
    } else {
      //Navigator.pop(context);
      Fluttertoast.showToast(
        msg: 'No Internet',
        gravity: ToastGravity.CENTER,
        toastLength: Toast.LENGTH_SHORT,
      );
    }
  }
}

class ClassListCallBack {
  String? success;

  List<ClassList> data = List.empty(growable: true);

  ClassListCallBack(this.success, this.data);

  ClassListCallBack.fromJson(Map<String, dynamic> json) {
    success = json['result'];
    var temp = json['data'] as List;
    data = temp.map((e) => ClassList.fromJson(e)).toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['result'] = success;
    data['data'] = this.data;
    return data;
  }
}

class ClassList {
  var id;
  var title;
  var logo;
  var path;
  var color_code;

  ClassList(
      this.id,
      this.title,
      this.logo,
      this.path,
      this.color_code,
      );

  ClassList.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    color_code = json['color_code'];
    logo = json['logo'];
    path = json['path'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['color_code'] = color_code;
    data['logo'] = logo;
    data['path'] = path;
    return data;
  }
}