import 'package:flutter/material.dart';
import 'package:islami_c23/ui/screens/main_tabs/tabs/hadeth/hadeth_tab.dart';
import 'package:islami_c23/utils/app_assets.dart';
import 'package:islami_c23/utils/app_colors.dart';
import 'package:islami_c23/utils/app_text_styles.dart';

class HadethDetailsScreen extends StatefulWidget {
  final HadethDM hadeth;

  HadethDetailsScreen({super.key, required this.hadeth});

  @override
  State<HadethDetailsScreen> createState() => _SuraDetailsScreenState();
}

class _SuraDetailsScreenState extends State<HadethDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        centerTitle: true,
        title: Text(
          "Hadeth ${widget.hadeth.index}",
          style: AppTextStyles.goldBold20,
        ),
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
                      widget.hadeth.title,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.goldBold20,
                    ),
                  ),
                  Image.asset(AppAssets.rightCorner, color: AppColors.gold),
                ],
              ),

              Text(
                widget.hadeth.content,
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
}

