// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:sizer/sizer.dart';

// import '../../core/app_export.dart';
// import '../../providers/language_provider.dart';

// class ArticleDetailScreen extends StatelessWidget {
//   final String title;
//   final String category;

//   const ArticleDetailScreen({
//     Key? key,
//     required this.title,
//     required this.category,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     final languageProvider = Provider.of<LanguageProvider>(context);
    
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           title,
//           style: Theme.of(context).textTheme.titleLarge?.copyWith(
//                 fontWeight: FontWeight.w600,
//               ),
//         ),
//         backgroundColor: Theme.of(context).colorScheme.surface,
//         elevation: 0,
//         leading: IconButton(
//           icon: Icon(
//             Icons.arrow_back,
//             color: Theme.of(context).colorScheme.onSurface,
//           ),
//           onPressed: () => Navigator.pop(context),
//         ),
//       ),
//       body: SingleChildScrollView(
//         padding: EdgeInsets.all(4.w),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Category badge
//             Container(
//               padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
//               decoration: BoxDecoration(
//                 color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: Text(
//                 languageProvider.currentLanguage == 'bn' 
//                     ? _translateCategory(category, languageProvider.currentLanguage) 
//                     : category,
//                 style: Theme.of(context).textTheme.labelLarge?.copyWith(
//                       color: Theme.of(context).colorScheme.primary,
//                       fontWeight: FontWeight.w500,
//                     ),
//               ),
//             ),
//             SizedBox(height: 2.h),
            
//             // Article title
//             Text(
//               title,
//               style: Theme.of(context).textTheme.headlineSmall?.copyWith(
//                     fontWeight: FontWeight.w700,
//                     color: Theme.of(context).colorScheme.onSurface,
//                   ),
//             ),
//             SizedBox(height: 2.h),
            
//             // Article content
//             _buildArticleContent(context, title),
            
//             SizedBox(height: 3.h),
            
//             // Action buttons
//             Row(
//               children: [
//                 Expanded(
//                   child: OutlinedButton(
//                     onPressed: () {
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         const SnackBar(
//                           content: Text('Article bookmarked'),
//                           duration: Duration(seconds: 1),
//                         ),
//                       );
//                     },
//                     style: OutlinedButton.styleFrom(
//                       padding: EdgeInsets.symmetric(vertical: 1.5.h),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                     ),
//                     child: const Text('Bookmark'),
//                   ),
//                 ),
//                 SizedBox(width: 4.w),
//                 Expanded(
//                   child: ElevatedButton(
//                     onPressed: () {
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         const SnackBar(
//                           content: Text('Share article'),
//                           duration: Duration(seconds: 1),
//                         ),
//                       );
//                     },
//                     style: ElevatedButton.styleFrom(
//                       padding: EdgeInsets.symmetric(vertical: 1.5.h),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                     ),
//                     child: const Text('Share'),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   String _translateCategory(String category, String currentLanguage) {
//     final Map<String, String> categoryTranslations = {
//       'Heart Rate': 'হৃদ হার',
//       'Blood Sugar': 'রক্তের চিনি',
//       'Weight & BMI': 'ওজন ও বিএমআই',
//       'Healthy Diet': 'স্বাস্থ্যকর ডায়েট',
//       'Blood Pressure': 'রক্তচাপ',
//     };
    
//     return categoryTranslations[category] ?? category;
//   }

//   Widget _buildArticleContent(BuildContext context, String originalTitle) {
//     // This would typically come from a data source or API
//     // For now, we'll provide placeholder content based on the title
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           _getArticleContent(originalTitle),
//           style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//                 height: 1.6,
//                 color: Theme.of(context).colorScheme.onSurfaceVariant,
//               ),
//         ),
//         SizedBox(height: 2.h),
//         Container(
//           padding: EdgeInsets.all(4.w),
//           decoration: BoxDecoration(
//             color: Theme.of(context).colorScheme.surface,
//             borderRadius: BorderRadius.circular(12),
//             border: Border.all(
//               color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.2),
//             ),
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 _translateText('Key Points'),
//                 style: Theme.of(context).textTheme.titleMedium?.copyWith(
//                       fontWeight: FontWeight.w600,
//                     ),
//               ),
//               SizedBox(height: 1.h),
//               ..._getKeyPoints(originalTitle).map((point) => Padding(
//                     padding: EdgeInsets.only(bottom: 1.h),
//                     child: Row(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Container(
//                           margin: EdgeInsets.only(top: 0.5.h, right: 2.w),
//                           width: 2.w,
//                           height: 2.w,
//                           decoration: BoxDecoration(
//                             color: Theme.of(context).colorScheme.primary,
//                             shape: BoxShape.circle,
//                           ),
//                         ),
//                         Expanded(
//                           child: Text(
//                             _translateText(point),
//                             style: Theme.of(context).textTheme.bodyMedium,
//                           ),
//                         ),
//                       ],
//                     ),
//                   )),
//             ],
//           ),
//         ),
//       ],
//     );
//   }

//   String _getArticleContent(String originalTitle) {
//     // Placeholder content - in a real app this would come from a data source
//     String content = 'This is detailed information about "$originalTitle". In a complete implementation, '
//         'this would contain comprehensive educational content about this health topic. '
//         'The content would be sourced from medical experts and reviewed for accuracy. '
//         'Users would find valuable information to help them understand and manage their health conditions.';
    
//     // Translate if needed
//     return _translateText(content);
//   }

//   List<String> _getKeyPoints(String originalTitle) {
//     // Placeholder key points - in a real app this would come from a data source
//     List<String> points = [
//       'Important health information related to this topic',
//       'Practical tips for management',
//       'When to seek medical attention',
//       'Prevention strategies',
//       'Common misconceptions clarified',
//     ];
    
//     // Translate if needed
//     return points.map((point) => _translateText(point)).toList();
//   }

//   String _translateText(String text) {
//     // In a real implementation, this would connect to a translation service
//     // For now, we'll just return the original text
//     // A full implementation would check the current language and translate accordingly
//     return text;
//   }
// }