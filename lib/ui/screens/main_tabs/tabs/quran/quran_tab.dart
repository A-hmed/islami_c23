import 'package:flutter/material.dart';
import 'package:islami_c23/ui/screens/main_tabs/tabs/quran/sura_row.dart';
import 'package:islami_c23/utils/app_assets.dart';
import 'package:islami_c23/utils/app_colors.dart';
import 'package:islami_c23/utils/app_constants.dart';
import 'package:islami_c23/utils/app_text_styles.dart';

class QuranTab extends StatefulWidget {
  const QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppAssets.quranBg),
          fit: BoxFit.fill,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Image.asset(AppAssets.imgHeader),
          SizedBox(height: 20),
          buildSearchTextField(),
          SizedBox(height: 20),
          // buildMostRecentSuras(),
          SizedBox(height: 20),
          Text("Suras list", style: AppTextStyles.whiteBold14),
          SizedBox(height: 20),
          buildSuraListView(),
        ],
      ),
    );
  }

  Widget buildSuraListView() {
    return Expanded(
      child: ListView.builder(
        itemBuilder: (context, index) {
          return SuraRow(
            sura: SuraDM(
              AppConstants.englishSuraNames[index],
              AppConstants.arabicSuraNames[index],
              AppConstants.ayaNumbers[index],
              index,
            ),
          );
        },
        padding: EdgeInsets.zero,
        itemCount: AppConstants.arabicSuraNames.length,
      ),
    );
  }

  Widget buildSearchTextField() {
    var border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: AppColors.gold, width: 1),
    );
    return TextField(
      decoration: InputDecoration(
        border: border,
        errorBorder: border,
        focusedBorder: border,
        focusedErrorBorder: border,
        disabledBorder: border,
        enabledBorder: border,
        prefixIcon: ImageIcon(
          AssetImage(AppAssets.icQuran),
          color: AppColors.gold,
        ),
        labelText: "Sura name",
        labelStyle: AppTextStyles.whiteBold14,
      ),
      style: AppTextStyles.whiteBold16,
      cursorColor: AppColors.white,
    );
  }

  buildMostRecentSuras() {
    return Container(
      height: MediaQuery.of(context).size.height * .20,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            "Most Recently",
            style: AppTextStyles.whiteBold14,
            textAlign: TextAlign.left,
          ),
          SizedBox(height: 12),
          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 20,
              itemBuilder: (context, index) {
                var width = MediaQuery.of(context).size.width;
                return Container(
                  width: width * .7,
                  margin: EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: AppColors.gold,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Text("Al-Anbiya", style: AppTextStyles.blackBold24),
                            Text("الأنبياء", style: AppTextStyles.blackBold24),
                            Text(
                              "112 Verses",
                              style: AppTextStyles.blackBold16,
                            ),
                          ],
                        ),
                      ),
                      Image.asset(AppAssets.imgMostRecent),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
