import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:kolhapur_tourism/ui/FAQ/Card_FAQ.dart';
import 'package:kolhapur_tourism/util/app_util.dart';

class FAQScreen extends StatefulWidget {
  const FAQScreen({Key? key}) : super(key: key);

  @override
  _FAQScreenState createState() => _FAQScreenState();
}

class _FAQScreenState extends State<FAQScreen> {
  @override
  Widget build(BuildContext context) {
    return  SafeArea(
        top: false,
        bottom: true,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'Travel Aid',
            textAlign: TextAlign.center,
            style: TextStyle(
                color: AppColors.textColor,
                fontFamily: 'segoe-ui',
                fontWeight: FontWeight.w600,
                fontSize: 18),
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
          backgroundColor: AppColors.appBarColor,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(15, 15, 15, 15),
            child: Column(
              children: [
                Stack(alignment: Alignment.bottomCenter, children: <Widget>[
                  Image.asset(
                    AppAssetsConstants.KolhapurFAQ,
                    fit: BoxFit.cover,
                    height: 200,
                  ),
                  Container(
                    color: Colors.black.withOpacity(0.6),
                    alignment: Alignment.bottomLeft,
                    child: Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: RichText(
                        text: const TextSpan(
                          children: <TextSpan>[
                            TextSpan(
                                text: 'Kolhapur FAQ\'s',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontFamily: 'segoe-ui',
                                    fontWeight: FontWeight.w400,
                                    fontSize: 20)),
                          ],
                        ),
                      ),
                    ),
                  ),
                ]),
                const SizedBox(
                  height: 10,
                ),
                ListView(
                  shrinkWrap: true,
                  primary: false,
                  children: const [
                    CardFAQ(
                        question: "First-Aid Kit",
                        answer: '•'
                            ' Pain Relief'
                            '\n'
                            '•'
                            ' Bandage'
                            '\n'
                            '•'
                            ' Diarrhoea Medicine'
                            '\n'
                            '•'
                            ' Insect Repellent'
                            '\n'
                            '•'
                            ' Sunscreen'
                            '\n'
                            '•'
                            ' Sunburn Relief'
                            '\n'
                            '•'
                            ' Antibiotic Cream'
                            '\n'
                            '•'
                            ' Prescribed medicine (i.e.. malaria tablets)'
                            '\n'
                            '•'
                            ' Water Purification Tablets'
                            '\n'
                            '•'
                            ' Toothbrush/Paste'
                            '\n'
                            '•'
                            ' Deodorant'
                            '\n'
                            '•'
                            ' Soap'
                            '\n'
                            '•'
                            ' Mini Mirror'
                            '\n'
                            '•'
                            ' Shampoo'
                            '\n'
                            '•'
                            ' Toilet roll or packets of tissues (invaluable)'
                            '\n'
                            '•'
                            ' Shaving Cream / razors'),
                    CardFAQ(
                        question: "Clothes",
                        answer: '•'
                            ' Boots/hiking shoes'
                            '\n'
                            '•'
                            ' Sandals'
                            '\n'
                            '•'
                            ' Trousers'
                            '\n'
                            '•'
                            ' Shorts/skirt'
                            '\n'
                            '•'
                            ' Sunscreen'
                            '\n'
                            '•'
                            ' Windproof jacket'
                            '\n'
                            '•'
                            ' T-shirts'
                            '\n'
                            '•'
                            ' Socks'
                            '\n'
                            '•'
                            ' Underwear'
                            '\n'
                            '•'
                            ' Sweater'
                            '\n'
                            '•'
                            ' Headscarf/hat'
                            '\n'
                            '•'
                            ' Sunglasses'
                            '\n'
                            '•'
                            ' Laundry line'
                            '\n'
                            '•'
                            ' Laundry soap'
                            '\n'
                            '•'
                            ' Thread & Needle'
                            '\n'
                            '•'
                            ' Extra shoelaces'
                            '\n'
                            '•'
                            ' Towel'),
                    CardFAQ(
                        question: "Documents",
                        answer: '•'
                            ' Passport'
                            '\n'
                            '•'
                            ' Tickets'
                            '\n'
                            '•'
                            ' Travelers cheques'
                            '\n'
                            '•'
                            ' Visa/Master card'
                            '\n'
                            '•'
                            ' Visa (for entry into another country if necessary)'
                            '\n'
                            '•'
                            ' Driver’s License'
                            '\n'
                            '•'
                            ' Extra passport photos (for visas, etc.)'
                            '\n'
                            '•'
                            ' Copies of all documents'
                            '\n'
                            '•'
                            ' Money belt'
                            '\n'
                            '•'
                            ' Wallets'
                            '\n'
                            '•'
                            ' Travel Lock'
                            '\n'
                            '•'
                            ' Luggage I.D. Tags'),
                    CardFAQ(
                        question: "Other documents",
                        answer: '•'
                            ' Camera'
                            '\n'
                            '•'
                            ' Film'
                            '\n'
                            '•'
                            ' Batteries for camera'
                            '\n'
                            '•'
                            ' Playing cards'
                            '\n'
                            '•'
                            ' Pens'
                            '\n'
                            '•'
                            ' Batteries'
                            '\n'
                            '•'
                            ' Compass'
                            '\n'
                            '•'
                            ' Maps'
                            '\n'
                            '•'
                            ' Flashlight'
                            '\n'
                            '•'
                            ' Swiss Army Knife'
                            '\n'
                            '•'
                            ' Lighter'
                            '\n'
                            '•'
                            ' Dettol soap'
                            '\n'
                            '•'
                            ' Travel Watch or Alarm'
                            '\n'
                            '•'
                            ' Small Torch & Batteries'
                            '\n'
                            '•'
                            ' Internati'),
                    CardFAQ(
                        question: "Suggestions for Tourists",
                        answer: '•'
                            ' Contact Govt. approved travel agents/ Tour operators for local sightseeing & excursions. Purchase Air, Rail and Bus tickets from   authorized agents only. List of Approved Travel agents is available at hotel Reception Counters.'
                            '\n'
                            '•'
                            ' In case you need a guide, hire the services of an approved guide only. For verification you may ask for Identity Card.'
                            '\n'
                            '•'
                            ' Tourists carrying a camera / video camera, should check whether, Photography/ Video shooting is permitted inside the tourist place.'
                            '\n'
                            '•'
                            ' Exchange your money only through a Bank, Authorized money changers & Hotels and insist on receipt. Contact nearest Hotel for   assistance/information.'
                            '\n'
                            '•'
                            ' In case of theft /loss, Immediately contact nearest Police Station.'
                            '\n'
                            '•'
                            ' While visiting religious places please respect local traditions/ customs.'
                            '\n'
                            '•'
                            ' Encouragement to Beggars, strangers and touts may create problems in your visit.'
                            '\n'
                            '•'
                            ' Do not be lured in by strangers who may try to gain your confidence and propose quick money for delivering any packet abroad   containing gems/Jewellery etc.'
                            '\n'),
                    CardFAQ(
                        question: "When Traveling",
                        answer: '•'
                            ' During traveling, you would encounter various new problems. For instance, an emergency happens to you and you are badly off for help; or you don’t know the area code and zip code of your destination; etc. As a matter of fact, all of these are solvable matters. To make your trip a breeze, here you can get the tips of adoption, airport construction fee, area code & zip code, business hour, complaints, drinking water, electricity, emergencies, media, medical service and so on.'),
                    CardFAQ(
                        question: "Emergency Phone Numbers",
                        answer: '•'
                            ' Local Telephone Directory	197'
                            '\n'
                            '•'
                            ' Ask Me Services	2530053'
                            '\n'
                            '•'
                            ' Police Control Room	100'
                            '\n'
                            '•'
                            ' Ambulance	102, 26444639'
                            '\n'
                            '•'
                            ' Fire Brigade	101, 2537221'
                            '\n'
                            '•'
                            ' Central Bus Stand	2650620,2652185'
                            '\n'
                            '•'
                            ' Air Deccan	2561105'
                            '\n'
                            '•'
                            ' General Hospital (Government), CPR	2644337'
                            '\n'
                            '•'
                            ' Superintendent of Police'
                            '\n'
                            '•'
                            ' Tourist Reception Center/ MTDC office'),
                    CardFAQ(
                        question: "Emergency Numbers",
                        answer:
                            '•'
                            ' Police	100'
                            '\n'
                            '•'
                            ' Fire Force	101' ),
                    CardFAQ(
                        question: "Customs to keep in Mind",
                        answer:
                            '•'
                            ' You have to remove your shoes before entering a shrine/ Temple'
                            '\n'
                            '•'
                            ' Drinking alcoholic beverages on the premises or speaking in a raised voice is prohibited.'
                            '\n'
                            '•'
                            ' Women should always be properly dressed and should cover their head before entering a Sikh gurudwara or a mosque.'
                            '\n'
                            '•'
                            ' When you enter a mosque, you are supposed to step right foot first into the courtyard.'
                            '\n'
                            '•'
                            ' In some Hindu and Jain temples all leather products like shoes, belts, handbags, camera cases etc. are prohibited.'
                            '\n'
                            '•'
                            ' Many temples also expect visitors to purify themselves by washing their hands and feet under a tap or tank available there before   entering.'
                            '\n'
                            '•'
                            ' No visitor in a gurudwara should keep his feet pointing towards the Holy Book or step over any one sitting in prayer or meditation.'
                            ),
                    CardFAQ(
                        question: "Leaving India",
                        answer:
                            '•'
                            ' All animal products, souvenirs, and trophies are subject to the Wildlife (Protection) Act, 1972. The export of skins made from protected wildlife species (except crocodile-leather goods) is not allowed. Such items cannot be imported into many countries, including the United States. Items more than 100 years old cannot be exported without a permit from the Archaeological Survey, which has an office in Delhi. Reputable shops will provide you with the required permit or help you procure it. Indian Customs will detain items without permits if they are believed to be over 100 years old.'),
                    CardFAQ(
                        question: "Climate",
                        answer:
                            '•'
                            ' Kolhapur is situated in the western hilly part of Maharashtra with a bit higher altitude. So, the overall climate of the area is cool. But during summer, it tends to be warm and dry. June to September is the monsoon season in Kolhapur.'),
                    CardFAQ(
                        question: "Language",
                        answer:
                            '•'
                            ' In Maharashtra, the official and most common language is Marathi. However, both Hindi and English are widely spoken.'),
                    CardFAQ(
                        question: "Photography",
                        answer:
                            '•'
                            ' It is probably better to ask before taking pictures of people — while some may be thrilled, others may find it offensive. Some tourist spots such as religious shrines and restricted areas may prohibit photography.'),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
