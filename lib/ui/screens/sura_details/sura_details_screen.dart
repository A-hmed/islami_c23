import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_c23/ui/screens/main_tabs/tabs/quran/sura_row.dart';
import 'package:islami_c23/utils/app_assets.dart';
import 'package:islami_c23/utils/app_colors.dart';
import 'package:islami_c23/utils/app_text_styles.dart';

class SuraDetailsScreen extends StatefulWidget {
  final SuraDM sura;

  SuraDetailsScreen({super.key, required this.sura});

  @override
  State<SuraDetailsScreen> createState() => _SuraDetailsScreenState();
}

class _SuraDetailsScreenState extends State<SuraDetailsScreen> {
  String suraContent = "";

  @override
  void initState() {
    super.initState();
    readSuraFile();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        centerTitle: true,
        title: Text(widget.sura.suraNameEn, style: AppTextStyles.goldBold20),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                children: [
                  Image.asset(AppAssets.leftCorner, color: AppColors.gold),

                  Expanded(
                    child: Text(
                      widget.sura.suraNameAr,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.goldBold20,
                    ),
                  ),
                  Image.asset(AppAssets.rightCorner, color: AppColors.gold),
                ],
              ),

              Text(
                suraContent,
                textAlign: TextAlign.center,
                style: AppTextStyles.goldBold20,
                textDirection: TextDirection.rtl,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future readSuraFile() async {
    suraContent = await rootBundle.loadString(
      "assets/files/suras/${widget.sura.index + 1}.txt",
    );
    List<String> lines = suraContent.split("\n");
    for (int i = 0; i < lines.length; i++) {
      lines[i] += "{${i + 1}} ";
    }
    suraContent = lines.join();
    setState(() {});
  }
}
