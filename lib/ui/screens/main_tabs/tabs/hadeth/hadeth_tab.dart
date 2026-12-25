import 'package:carousel_slider/carousel_slider.dart'
    show CarouselSlider, CarouselOptions;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_c23/utils/app_assets.dart';
import 'package:islami_c23/utils/app_colors.dart';
import 'package:islami_c23/utils/app_routes.dart';
import 'package:islami_c23/utils/app_text_styles.dart';

class HadethDM {
  String title;
  String content;
  int index;

  HadethDM(this.title, this.content, this.index);
}

class HadethTab extends StatefulWidget {
  HadethTab({super.key});

  @override
  State<HadethTab> createState() => _HadethTabState();
}

class _HadethTabState extends State<HadethTab> {
  List<HadethDM> ahadeth = [];

  @override
  void initState() {
    super.initState();
    readAhadethFile();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppAssets.ahadethBg),
          fit: BoxFit.fill,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Image.asset(AppAssets.imgHeader),
          SizedBox(height: 20),
          buildAhadethCarousel(),
        ],
      ),
    );
  }

  // "     ahmed        ".trim() -> "ahmed"
  void readAhadethFile() async {
    String fileContent = await rootBundle.loadString(
      "assets/files/ahadeth.txt",
    );
    List<String> hadethList = fileContent.split("#");
    for (int i = 0; i < hadethList.length; i++) {
      List<String> hadethLines = hadethList[i].trim().split("\n");
      String title = hadethLines[0];
      hadethLines.removeAt(0);
      String content = hadethLines.join();
      ahadeth.add(HadethDM(title, content, i + 1));
    }
    setState(() {});
  }

  Widget buildAhadethCarousel() {
    return Expanded(
      child: CarouselSlider.builder(
        options: CarouselOptions(
          autoPlay: true,
          aspectRatio: 2.0,
          enlargeCenterPage: true,
          height: double.infinity,
        ),
        itemBuilder: (context, index, realIdx) {
          return buildHadethCard(ahadeth[index]);
        },
        itemCount: ahadeth.length,
      ),
    );
  }

  Widget buildHadethCard(HadethDM hadeth) {
    return InkWell(
      onTap: () {
        Navigator.push(context, AppRoutes.hadethDetails(hadeth));
      },
      child: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(AppAssets.hadethCardBg)),
          color: AppColors.gold,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Image.asset(AppAssets.leftCorner),
                Expanded(
                  child: Text(
                    hadeth.title,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.blackBold16,
                  ),
                ),
                Image.asset(AppAssets.rightCorner),
              ],
            ),

            Expanded(
              child: Text(
                hadeth.content,
                textAlign: TextAlign.center,
                style: AppTextStyles.blackBold16,
                textDirection: TextDirection.rtl,
              ),
            ),
            Image.asset(AppAssets.imgMosque),
          ],
        ),
      ),
    );
  }
}
