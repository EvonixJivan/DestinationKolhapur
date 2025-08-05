import 'package:flutter/material.dart';
import 'package:kolhapur_tourism/util/app_util.dart';
import 'package:url_launcher/url_launcher.dart';

class CardTravelAgent extends StatefulWidget {
  final String Name;
  final String CName;
  String image = "";
  String contact = "";

  CardTravelAgent({
    Key? key,
    required this.Name,
    required this.CName,
    required this.image,
    required this.contact,
  }) : super(key: key);

  @override
  _CardTravelAgentState createState() => _CardTravelAgentState();
}

class _CardTravelAgentState extends State<CardTravelAgent> {
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(6),
      ),
      child: Column(
        children: [
          InkWell(
            onTap: () {
              setState(() {});
            },
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: SizedBox(
                        height: 30,
                        width: 30,
                        child: Image.network(widget.image)
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(0, 8, 0, 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        capitalize(widget.Name),
                        style: const TextStyle(
                          fontSize: 14,
                          fontFamily: 'segoe-ui',
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      SizedBox(
                        width: 170,
                        child: Text(
                          capitalize(widget.CName),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12,
                            fontFamily: 'segoe-ui',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const Expanded(child: Text('')),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child:
                  TextButton(
                    onPressed: () async {
                      //_launchPhoneURL(widget.contact.toString());
                       launch("tel:${widget.contact}");
                    },
                    child: Image.asset(
                      AppAssetsConstants.PhoneIcon,
                      fit: BoxFit.cover,
                      height: 25,
                    ),
                  ),
                  //Icon(Icons.star,color: Colors.amber,size: 20,),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String capitalize(String str) {
    return "${str[0].toUpperCase()}${str.substring(1).toLowerCase()}";
  }

  _launchPhoneURL(String phoneNumber) async {
    String url = 'tel:$phoneNumber';
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }
}
