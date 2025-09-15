import '../utils/app_assets.dart';

class Category{
  String id;
  String title;
  String image;
  Category({
    required this.id,
    required this.title,
    required this.image
});
  //business entertainment general health science sports technology
  static List<Category> getCategoriesList(bool isDark){
    return[
      Category(id: 'general', title: 'General', image: isDark?
      AppAssets.generalDarkImg:AppAssets.generalLightImg
      ),
      Category(id: 'business', title: 'Business', image: isDark?
      AppAssets.businessDarkImg:AppAssets.businessLightImg
      ),
      Category(id: 'sports', title: 'Sports', image: isDark?
      AppAssets.sportDarkImg:AppAssets.sportLightImg
      ),
      Category(id: 'technology', title: 'Technology', image: isDark?
      AppAssets.technologyDarkImg:AppAssets.technologyLightImg
      ),
      Category(id: 'entertainment', title: 'Entertainment', image: isDark?
      AppAssets.entertainmentDarkImg:AppAssets.entertainmentLightImg
      ),
      Category(id: 'health', title: 'Health', image: isDark?
      AppAssets.healthDarkImg:AppAssets.healthLightImg
      ),

      Category(id: 'science', title: 'Science', image: isDark?
      AppAssets.scienceDarkImg:AppAssets.scienceLightImg
      ),
    ];
  }
}