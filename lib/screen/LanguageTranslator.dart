import 'package:ai_chat_generate_image_translatelanguage/Controllers/TranslateController.dart';
import 'package:ai_chat_generate_image_translatelanguage/widgets/Language_sheet.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

class Languagetranslator extends StatefulWidget {
  const Languagetranslator({super.key});

  @override
  State<Languagetranslator> createState() => _LanguagetranslatorState();
}

class _LanguagetranslatorState extends State<Languagetranslator> {

  final _c = TranslateController();
  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.sizeOf(context);

    return Scaffold(
      //app bar
      appBar: AppBar(
        title: const Text('Multi Language Translator'),
      ),

      //body
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.only(top: mq.height * .02, bottom: mq.height * .1),
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            //from language
            InkWell(
              onTap: () => Get.bottomSheet(LanguageSheet(c: _c, s: _c.from)),
              borderRadius: const BorderRadius.all(Radius.circular(15)),
              child: Container(
                height: 50,
                width: mq.width * .4,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                    border: Border.all(color: Colors.blue),
                    borderRadius: const BorderRadius.all(Radius.circular(15))),
                child:
                Obx(() => Text(_c.from.isEmpty ? 'Auto' : _c.from.value)),
              ),
            ),

            //swipe language btn
            IconButton(
                onPressed: _c.swap,
                icon: Obx(
                      () => Icon(
                    CupertinoIcons.repeat,
                    color: _c.to.isNotEmpty && _c.from.isNotEmpty
                        ? Colors.blue
                        : Colors.grey,
                  ),
                )),

            //to language
            InkWell(
              onTap: () => Get.bottomSheet(LanguageSheet(c: _c, s: _c.to)),
              borderRadius: const BorderRadius.all(Radius.circular(15)),
              child: Container(
                height: 50,
                width: mq.width * .4,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                    border: Border.all(color: Colors.blue),
                    borderRadius: const BorderRadius.all(Radius.circular(15))),
                child: Obx(() => Text(_c.to.isEmpty ? 'To' : _c.to.value)),
              ),
            ),
          ]),

          //text field
          Padding(
            padding: EdgeInsets.symmetric(
                horizontal: mq.width * .04, vertical: mq.height * .035),
            child: TextFormField(
              controller: _c.textC,
              minLines: 5,
              maxLines: null,
              onTapOutside: (e) => FocusScope.of(context).unfocus(),
              decoration: const InputDecoration(
                  hintText: 'Translate anything you want...',
                  hintStyle: TextStyle(fontSize: 13.5),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10)))),
            ),
          ),

          //result field
          Obx(() => _translateResult()),

          //for adding some space
          SizedBox(height: mq.height * .04),

          // translate btn
                Align(
                  child: ElevatedButton(
                    onPressed: () {
                      _c.googleTranslate();
                    },
                    child: Text("Translate"),
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      foregroundColor: Colors.white,
                      shape: const StadiumBorder(),
                      textStyle: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
                      minimumSize: Size(mq.width * 0.5, 60),
                      backgroundColor: Colors.blue,
                    ),
                  ),
                ),
        ],
      ),
    );
  }

  Widget _translateResult() => switch (_c.status.value) {
    Status.none => const SizedBox(),
    Status.completed => Padding(
      padding: EdgeInsets.symmetric(horizontal: MediaQuery.sizeOf(context).width * .04),
      child: TextFormField(
        controller: _c.resultC,
        maxLines: null,
        onTapOutside: (e) => FocusScope.of(context).unfocus(),
        decoration: const InputDecoration(
            border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(10)))),
      ),
    ),
    // Status.loading => const Align(child: )
    // TODO: Handle this case.
    Status.loading => Container(
      height: 100,
      width: 100,
      child: Lottie.asset(
        "assets/images/LotieFiles/SplashScreen.json",
      ),
    ),
  };
}
    // return Scaffold(
    //   appBar: AppBar(
    //     title: const Text("Language Trabslator"),
    //   ),
    //   body: ListView(
    //     physics: const BouncingScrollPhysics(),
    //     padding: EdgeInsets.only(
    //       top: mq.height * 0.02,
    //       bottom: mq.height * .1,
    //     ),
    //     children: [
    //       Row(
    //         mainAxisAlignment: MainAxisAlignment.center,
    //         children: [
    //           //From Language
    //           InkWell(
    //             onTap: () => Get.bottomSheet(LanguageSheet(c: _c, s: _c.from)),
    //             borderRadius: BorderRadius.all(Radius.circular(20)),
    //             child: Container(
    //               alignment: Alignment.center,
    //               height: 50,
    //               width: mq.width * .4,
    //               decoration: BoxDecoration(
    //                 border: Border.all(color: Colors.blue),
    //                 borderRadius: BorderRadius.all(Radius.circular(20)),
    //               ),
    //               child: Obx(
    //                 () => Text(
    //                   _c.from.isEmpty ? "Auto" : _c.from.value,
    //                 ),
    //               ),
    //             ),
    //           ),
    //
    //           //Swipe Language Button
    //           IconButton(
    //               onPressed: () {
    //                 final temp = _c.from.value;
    //                 _c.from.value = _c.to.value;
    //                 _c.to.value = temp;
    //               },
    //               icon: Icon(
    //                 CupertinoIcons.repeat,
    //                 color: Colors.grey,
    //               )),
    //
    //           //To Language
    //           InkWell(
    //             onTap: () => Get.bottomSheet(LanguageSheet(c: _c, s: _c.to)),
    //             borderRadius: BorderRadius.all(Radius.circular(20)),
    //             child: Container(
    //               alignment: Alignment.center,
    //               height: 50,
    //               width: mq.width * .4,
    //               decoration: BoxDecoration(
    //                 border: Border.all(color: Colors.blue),
    //                 borderRadius: BorderRadius.all(Radius.circular(20)),
    //               ),
    //               child: Obx(
    //                 () => Text(
    //                   _c.to.isEmpty ? "To" : _c.to.value,
    //                 ),
    //               ),
    //             ),
    //           )
    //         ],
    //       ),
    //
    //       // Input Field
    //       Padding(
    //         padding: EdgeInsets.symmetric(
    //             vertical: mq.height * 0.04, horizontal: mq.width * 0.04),
    //         child: TextField(
    //           controller: _c.textC,
    //           minLines: 5,
    //           maxLines: null,
    //           onTapOutside: (e) => FocusScope.of(context).unfocus(),
    //           style: TextStyle(color: Colors.black, fontSize: 18),
    //           decoration: InputDecoration(
    //             border: OutlineInputBorder(
    //               borderRadius: BorderRadius.circular(15),
    //             ),
    //             hintText: "Translate anything you want....",
    //             hintStyle: TextStyle(fontSize: 15, overflow: TextOverflow.clip),
    //           ),
    //         ),
    //       ),
    //
    //       //Output field
    //       // showing this if the result is not empty
    //       if (_c.resultC.text.isNotEmpty)
    //         Padding(
    //           padding: EdgeInsets.symmetric(horizontal: mq.width * 0.04),
    //           child: TextField(
    //             controller: _c.resultC,
    //             maxLines: null,
    //             onTapOutside: (e) => FocusScope.of(context).unfocus(),
    //             style: TextStyle(color: Colors.black, fontSize: 18),
    //             decoration: InputDecoration(
    //               border: OutlineInputBorder(
    //                 borderRadius: BorderRadius.circular(15),
    //               ),
    //             ),
    //           ),
    //         ),
    //
    //       SizedBox(
    //         height: mq.height * .04,
    //       ),
    //
    //       //Btn to translate the text
    //       Align(
    //         child: ElevatedButton(
    //           onPressed: () {
    //             _c.googleTranslate();
    //           },
    //           child: Text("Translate"),
    //           style: ElevatedButton.styleFrom(
    //             elevation: 0,
    //             foregroundColor: Colors.white,
    //             shape: const StadiumBorder(),
    //             textStyle: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
    //             minimumSize: Size(mq.width * 0.5, 60),
    //             backgroundColor: Colors.blue,
    //           ),
    //         ),
    //       ),
    //     ],
    //   ),
    // );
