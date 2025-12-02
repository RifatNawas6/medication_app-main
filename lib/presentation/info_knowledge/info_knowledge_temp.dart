// import 'package:flutter/material.dart';
// import 'package:sizer/sizer.dart';

// import '../../core/app_export.dart';
// import '../../widgets/custom_icon_widget.dart';
// import 'article_detail.dart';

// // This is a temporary file to create a clean version of HealthCategoryDetailPage
// // The original file has syntax errors that need to be fixed

// class HealthCategoryDetailPage extends StatelessWidget {
//   final String title;

//   const HealthCategoryDetailPage({Key? key, required this.title})
//       : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Theme.of(context).scaffoldBackgroundColor,
//       appBar: AppBar(
//         title: Text(
//           title,
//           style: Theme.of(context).textTheme.titleLarge?.copyWith(
//                 fontWeight: FontWeight.w600,
//                 color: Theme.of(context).colorScheme.onSurface,
//               ),
//         ),
//         backgroundColor: Theme.of(context).scaffoldBackgroundColor,
//         elevation: 0,
//         leading: IconButton(
//           onPressed: () => Navigator.of(context).pop(),
//           icon: CustomIconWidget(
//             iconName: 'arrow_back',
//             color: Theme.of(context).colorScheme.onSurface,
//             size: 6.w,
//           ),
//         ),
//       ),
//       body: SingleChildScrollView(
//         physics: const BouncingScrollPhysics(),
//         child: Container(
//           margin: EdgeInsets.all(4.w),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               SizedBox(height: 2.h),
//               Text(
//                 'About $title',
//                 style: Theme.of(context).textTheme.headlineSmall?.copyWith(
//                       fontWeight: FontWeight.w600,
//                       color: Theme.of(context).colorScheme.onSurface,
//                     ),
//               ),
//               SizedBox(height: 2.h),
//               Container(
//                 padding: EdgeInsets.all(4.w),
//                 decoration: BoxDecoration(
//                   color: Theme.of(context).cardColor,
//                   borderRadius: BorderRadius.circular(12),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black.withValues(alpha: 0.05),
//                       blurRadius: 8,
//                       offset: const Offset(0, 2),
//                     ),
//                   ],
//                 ),
//                 child: Text(
//                   _getContentForCategory(title),
//                   style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//                         color: Theme.of(context).colorScheme.onSurfaceVariant,
//                       ),
//                 ),
//               ),
//               SizedBox(height: 3.h),
//               Text(
//                 'Related Articles',
//                 style: Theme.of(context).textTheme.headlineSmall?.copyWith(
//                       fontWeight: FontWeight.w600,
//                       color: Theme.of(context).colorScheme.onSurface,
//                     ),
//               ),
//               SizedBox(height: 2.h),
//               ...List.generate(_getArticleCountForCategory(title),
//                   (index) => _buildArticleRow(context, title, index)).toList(),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   String _getContentForCategory(String title) {
//     switch (title) {
//       case 'Heart Rate':
//         return 'Heart rate, also known as pulse, is the number of times your heart beats per minute. '
//             'A normal resting heart rate for adults ranges from 60 to 100 beats per minute. '
//             'Factors affecting heart rate include physical activity, stress, medications, and air temperature. '
//             'Monitoring your heart rate can help assess your cardiovascular fitness and overall health.';
//       case 'Blood Sugar':
//         return 'Blood sugar (glucose) is your body\'s main source of energy. '
//             'Blood sugar levels that are too high or too low can cause serious health problems. '
//             'For people without diabetes, normal blood sugar levels before meals range from 70 to 99 mg/dL. '
//             'Managing blood sugar involves healthy eating, regular physical activity, and monitoring levels as directed by your healthcare provider.';
//       case 'Weight & BMI':
//         return 'Body Mass Index (BMI) is a measure of body fat based on height and weight. '
//             'A BMI between 18.5 and 24.9 is considered normal for adults. '
//             'Maintaining a healthy weight reduces the risk of chronic diseases such as diabetes, heart disease, and certain cancers. '
//             'Weight management involves a balanced diet, regular exercise, and lifestyle modifications.';
//       case 'Healthy Diet':
//         return 'A healthy diet provides the nutrients your body needs to function properly. '
//             'It includes a variety of fruits, vegetables, whole grains, lean proteins, and healthy fats. '
//             'Limiting processed foods, added sugars, and sodium is important for maintaining good health. '
//             'Proper nutrition supports immune function, bone health, muscle strength, and cognitive function.';
//       case 'Blood Pressure':
//         return 'Blood pressure is the force of blood pushing against the walls of your arteries. '
//             'Normal blood pressure is below 120/80 mm Hg. '
//             'High blood pressure (hypertension) is often called the "silent killer" because it typically has no symptoms. '
//             'Managing blood pressure involves a healthy diet, regular exercise, limiting alcohol, reducing stress, and taking prescribed medications.';
//       default:
//         return 'Detailed information about $title will be available soon.';
//     }
//   }

//   int _getArticleCountForCategory(String title) {
//     switch (title) {
//       case 'Heart Rate':
//         return 17; // 17 rows for Heart Rate
//       case 'Blood Sugar':
//         return 13; // 13 rows for Blood Sugar
//       case 'Weight & BMI':
//         return 8; // 8 rows for Weight & BMI
//       case 'Healthy Diet':
//         return 7; // 7 rows for Healthy Diet
//       case 'Blood Pressure':
//         return 18; // 18 rows for Blood Pressure
//       default:
//         return 18; // 18 rows for other categories
//     }
//   }

//   Widget _buildArticleRow(BuildContext context, String category, int index) {
//     // Sample data for article rows
//     final Map<String, List<Map<String, dynamic>>> articleData = {
//       'Heart Rate': [
//         {'icon': 'monitor_heart', 'title': 'What is Heart rate?'},
//         {'icon': 'heart_broken', 'title': 'What is Arrhythmia?'},
//         {'icon': 'heart_broken', 'title': 'What is atrial fibrillation?'},
//         {'icon': 'heart_broken', 'title': 'What is angina pectoris?'},
//         {'icon': 'warning', 'title': 'Is angina pectoris dangerous?'},
//         {'icon': 'healing', 'title': 'What should I do to prevent angina pectoris?'},
//         {'icon': 'hotel', 'title': 'What is Resting dangerous?'},
//         {'icon': 'fitness_center', 'title': 'What measures help prevent tachycardia?'},
//         {'icon': 'track_changes', 'title': 'What is the target heart rate?'},
//         {'icon': 'restaurant', 'title': '7 eating principles to keep your heart healthy'},
//         {'icon': 'child_friendly', 'title': 'What Heart Rate in Children is Considered Normal?'},
//         {'icon': 'speed', 'title': 'How to recognise a rapid heart rate in children?'},
//         {'icon': 'compare_arrows', 'title': 'Why is the heart rate in children faster than in adults?'},
//         {'icon': 'heart_broken', 'title': 'What is Pediatric Arrhythmia?'},
//         {'icon': 'list', 'title': 'Common Types of Arrhythmias in Children'},
//         {'icon': 'favorite', 'title': 'Common Heart Conditions in Children'},
//         {'icon': 'ac_unit', 'title': 'Should individuals with heart disease Avoid Going out in Extremely Cold Weather?'},
//       ],
//       'Blood Sugar': [
//         {'icon': 'monitor_heart', 'title': 'How does blood sugar affect health?'},
//         {'icon': 'visibility', 'title': 'How to monitor blood sugar levels?'},
//         {'icon': 'trending_up', 'title': 'What is high blood sugar?'},
//         {'icon': 'warning', 'title': 'What are the symptoms of high blood sugar?'},
//         {'icon': 'dangerous', 'title': 'Danger of high blood sugar and how to treat it ?'},
//         {'icon': 'risk', 'title': 'Who is at risk of developing diabetes?'},
//         {'icon': 'pregnant_woman', 'title': 'What information about gestational diabetes?'},
//         {'icon': 'arrow_downward', 'title': 'What is hypoglycemia?'},
//         {'icon': 'healing', 'title': 'What are the symptoms of hypoglycemia?'},
//         {'icon': 'person_alert', 'title': 'Who is at risk of hypoglycemia?'},
//         {'icon': 'error', 'title': 'How dangerous is hypoglycemia?'},
//         {'icon': 'healing', 'title': 'How to treat hypoglycemia?'},
//         {'icon': 'emergency', 'title': 'What should you do when you experience low blood sugar?'},
//       ],
//       'Weight & BMI': [
//         {'icon': 'monitor_weight', 'title': 'What is BMI?'},
//         {'icon': 'info', 'title': 'Meaning of BMI index'},
//         {'icon': 'fitness_center', 'title': 'What to do to have an ideal BMI?'},
//         {'icon': 'scale', 'title': 'Why is it necessary to check your weight every day?'},
//         {'icon': 'help', 'title': 'What are the causes of obesity or being underweight?'},
//         {'icon': 'warning', 'title': 'Bad effects of being underweight or obese?'},
//         {'icon': 'directions_run', 'title': 'Exercises which are effective for weight loss.'},
//         {'icon': 'restaurant', 'title': 'Healthy diet!'},
//       ],
//       'Healthy Diet': [
//         {'icon': 'help', 'title': 'Why is Blood pressure measurement not supported in our app?'},
//         {'icon': 'favorite', 'title': 'What is the Relationship Between Diet and Cardiovascular Health?'},
//         {'icon': 'smoking_rooms', 'title': 'How Does Smoking Affect the Heart?'},
//         {'icon': 'heart_broken', 'title': 'Causes of Heart Disease'},
//         {'icon': 'local_cafe', 'title': 'Does coffee affect the Heart?'},
//         {'icon': 'psychology', 'title': 'Does Anxiety Affect the Heart?'},
//         {'icon': 'local_bar', 'title': 'Does Alcohol Consumption Affect the Heart?'},
//       ],
//       'Blood Pressure': [
//         {'icon': 'article', 'title': 'What is blood pressure?'},
//         {'icon': 'monitor_heart', 'title': 'Blood pressure levels'},
//         {'icon': 'format_list_numbered', 'title': 'What do the numbers mean?'},
//         {'icon': 'priority_high', 'title': 'Which numbers are more important?'},
//         {'icon': 'warning', 'title': 'Can hypertension cause problems?'},
//         {
//           'icon': 'directions_run',
//           'title': 'How does activity help lower your blood pressure?'
//         },
//         {
//           'icon': 'event',
//           'title': 'How often should you get your blood pressure checked?'
//         },
//         {
//           'icon': 'fitness_center',
//           'title': 'Which exercises should be avoided if you have high blood pressure?'
//         },
//         {'icon': 'pregnant_woman', 'title': 'High blood pressure in pregnancy'},
//         {
//           'icon': 'local_pharmacy',
//           'title': 'What types of medicines are used to treat high blood pressure?'
//         },
//         {
//           'icon': 'restaurant',
//           'title': 'Why does diet play an important role in managing high blood pressure?'
//         },
//         {'icon': 'fastfood', 'title': 'Control high blood pressure with food'},
//         {
//           'icon': 'help',
//           'title': 'Why is blood pressure measurement not supported in our app?'
//         },
//         {'icon': 'healing', 'title': 'Symptoms of Low Blood Pressure'},
//         {
//           'icon': 'keyboard_arrow_down',
//           'title': 'How to Lower your Blood pressure?'
//         },
//         {
//           'icon': 'restaurant_menu',
//           'title': 'Foods that help Lower Blood Pressure'
//         },
//         {
//           'icon': 'accessibility',
//           'title': 'How Low Blood Pressure Affects You'
//         },
//         {
//           'icon': 'family_restroom',
//           'title': 'What can parents do to prevent High Blood Pressure in their children?'
//         },
//       ],
//       'default': [
//         {'icon': 'article', 'title': 'Understanding Blood Pressure Readings'},
//         {'icon': 'monitor_heart', 'title': 'Managing High Blood Pressure'},
//         {'icon': 'favorite', 'title': 'Heart Health Tips'},
//         {'icon': 'monitor_weight', 'title': 'Weight Management Strategies'},
//         {'icon': 'nutrition', 'title': 'Balanced Diet Guidelines'},
//         {'icon': 'fitness_center', 'title': 'Exercise Recommendations'},
//         {'icon': 'medication', 'title': 'Medication Adherence'},
//         {'icon': 'local_hospital', 'title': 'Preventive Care'},
//         {'icon': 'psychology', 'title': 'Mental Wellness'},
//         {'icon': 'elderly', 'title': 'Senior Health Concerns'},
//         {'icon': 'family_restroom', 'title': 'Family Health History'},
//         {'icon': 'vaccines', 'title': 'Immunization Schedule'},
//         {'icon': 'emergency', 'title': 'Emergency Preparedness'},
//         {'icon': 'accessible', 'title': 'Accessibility Resources'},
//         {'icon': 'support', 'title': 'Caregiver Support'},
//         {'icon': 'local_pharmacy', 'title': 'Medication Safety'},
//         {'icon': 'health_and_safety', 'title': 'Safety at Home'},
//         {'icon': 'contact_emergency', 'title': 'Emergency Contacts'},
//       ],
//     };

//     final articles = category == 'Heart Rate'
//         ? articleData['Heart Rate']!
//         : category == 'Blood Sugar'
//             ? articleData['Blood Sugar']!
//             : category == 'Weight & BMI'
//                 ? articleData['Weight & BMI']!
//                 : category == 'Healthy Diet'
//                     ? articleData['Healthy Diet']!
//                     : category == 'Blood Pressure'
//                         ? articleData['Blood Pressure']!
//                         : articleData['default']!;

//     // Use modulo to cycle through the data if index exceeds the list length
//     final article = articles[index % articles.length];

//     return Container(
//       margin: EdgeInsets.only(bottom: 1.5.h),
//       decoration: BoxDecoration(
//         color: Theme.of(context).cardColor,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withValues(alpha: 0.05),
//             blurRadius: 8,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: ListTile(
//         contentPadding: EdgeInsets.all(3.w),
//         title: Text(
//           article['title']!,
//           style: Theme.of(context).textTheme.bodyLarge?.copyWith(
//                 fontWeight: FontWeight.w500,
//                 color: Theme.of(context).colorScheme.onSurface,
//               ),
//         ),
//         trailing: CustomIconWidget(
//           iconName: 'arrow_forward',
//           color: Theme.of(context).colorScheme.onSurface,
//           size: 5.w,
//         ),
//         onTap: () {
//           // Navigate to article detail screen
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) => ArticleDetailScreen(
//                 title: article['title']!,
//                 category: category,
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
