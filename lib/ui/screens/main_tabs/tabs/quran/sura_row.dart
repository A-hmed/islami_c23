import 'package:flutter/material.dart';
import 'package:islami_c23/utils/app_assets.dart';
import 'package:islami_c23/utils/app_routes.dart';
import 'package:islami_c23/utils/app_text_styles.dart';

class SuraDM {
  String suraNameAr;
  String suraNameEn;
  String versesNumber;
  int index;

  SuraDM(this.suraNameEn, this.suraNameAr, this.versesNumber, this.index);
}

class SuraRow extends StatelessWidget {
  final SuraDM sura;

  const SuraRow({super.key, required this.sura});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        // Navigator.pushNamed(context, "sura_details", arguments: sura);
        Navigator.push(context, AppRoutes.suraDetails(sura));
      },
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(18),
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(AppAssets.icNumbersFrame),
                  ),
                ),
                child: Text("${sura.index + 1}", style: AppTextStyles.whiteBold16),
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(sura.suraNameEn, style: AppTextStyles.whiteBold16),
                    SizedBox(height: 6),
                    Text(
                      "${sura.versesNumber} Verses",
                      style: AppTextStyles.whiteBold14,
                    ),
                  ],
                ),
              ),
              Text(sura.suraNameAr, style: AppTextStyles.whiteBold16),
            ],
          ),
          Divider(),
        ],
      ),
    );
  }
}
