import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import '../Controllers/ImageController.dart';

class AiImageGenerator extends StatefulWidget {
  const AiImageGenerator({super.key});

  @override
  State<AiImageGenerator> createState() => _AiImageGeneratorState();
}

class _AiImageGeneratorState extends State<AiImageGenerator> {
  final _c = Imagecontroller();

  @override
  void dispose() {
    _c.dispose(); // Dispose of controller to avoid memory leaks
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.sizeOf(context);

    return Scaffold(
      appBar: AppBar(
        title: Text("AI Image Generator"),
        actions: [
          Obx(() => _c.status.value == Status.completed
              ? Padding(
                  padding: const EdgeInsets.only(right: 6, bottom: 6),
                  child: IconButton(
                    onPressed: _c.ShareImage,
                    icon: Icon(Icons.share, size: 26),
                  ),
                )
              : const SizedBox()
          )
        ],
      ),
      floatingActionButton: Obx(() => _c.status.value == Status.completed
          ? Padding(
              padding: const EdgeInsets.only(right: 6, bottom: 6),
              child: FloatingActionButton(
                onPressed: _c.DownloadImage,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(15)),
                ),
                child: Icon(Icons.save_alt_rounded, size: 26),
              ),
            )
          : const SizedBox()),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.only(
          top: mq.height * 0.02,
          bottom: mq.height * .1,
          left: mq.width * 0.05,
          right: mq.width * 0.05,
        ),
        children: [
          // Input field
          TextField(
            controller: _c.textC,
            textAlign: TextAlign.center,
            minLines: 2,
            maxLines: null,
            onTapOutside: (e) => FocusScope.of(context).unfocus(),
            style: TextStyle(color: Colors.black, fontSize: 18),
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(25),
              ),
              hintText:
                  "Imagine something wonderful & innovative \nI will generate it for you 😊",
              hintStyle: TextStyle(fontSize: 15, overflow: TextOverflow.clip),
            ),
          ),

          // Output Image
          Container(
            height: mq.height * 0.4,
            margin: EdgeInsets.symmetric(
                vertical: mq.height * .015, horizontal: mq.width * 0.014),
            alignment: Alignment.center,
            child: Obx(() => _aiImage()),
          ),

          // List of image generated
          Obx(
            () => _c.imageList.isEmpty
                ? const SizedBox()
                : SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.symmetric(vertical: 20),
                    child: Wrap(
                      spacing: 10,
                      children: _c.imageList
                          .map((e) => InkWell(
                                onTap: () {
                                  _c.url.value = e;
                                },
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: CachedNetworkImage(
                                    imageUrl: e,
                                    height: 100,
                                    // width: 100,
                                    placeholder: (context, url) => Container(
                                      height: 50,
                                      width: 50,
                                      child: Lottie.asset(
                                          "assets/images/LotieFiles/SplashScreen.json"),
                                    ),
                                    errorWidget: (context, url, error) =>
                                        const SizedBox(),
                                  ),
                                ),
                              ))
                          .toList(),
                    ),
                  ),
          ),

          // Btn to generate image
          Align(
            child: ElevatedButton(
              onPressed: _c.searchAiImage,
              child: Text("Generate"),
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


  // Code that generates image and handles loading and error state
  Widget _aiImage() {
    switch (_c.status.value) {
      case Status.none:
        return Lottie.asset(
          "assets/images/LotieFiles/ImageGenerator.json",
        );
      case Status.loading:
        return Container(
          height: 100,
          width: 100,
          child: Lottie.asset(
            "assets/images/LotieFiles/SplashScreen.json",
          ),
        );
      case Status.completed:
        return ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: CachedNetworkImage(
            imageUrl: _c.url.value,
            placeholder: (context, url) => Container(
              height: 100,
              width: 100,
              child: Lottie.asset(
                "assets/images/LotieFiles/SplashScreen.json",
              ),
            ),
            errorWidget: (context, url, error) => const SizedBox(),
          ),
        );
      default:
        return const SizedBox(); // Default fallback in case of any other state
    }
  }
}
