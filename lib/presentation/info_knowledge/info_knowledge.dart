import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_icon_widget.dart';

class InfoKnowledgeScreen extends StatefulWidget {
  const InfoKnowledgeScreen({super.key});

  @override
  State<InfoKnowledgeScreen> createState() => _InfoKnowledgeScreenState();
}

class _InfoKnowledgeScreenState extends State<InfoKnowledgeScreen> {
  // Sample data for quick tips
  final List<Map<String, dynamic>> quickTips = [
    {
      'id': 1,
      'title': 'Stay Hydrated',
      'description': 'Encourage 8 glasses of water daily for optimal health.',
      'icon': 'local_drink',
    },
    {
      'id': 2,
      'title': 'Regular Exercise',
      'description': '30 minutes of daily activity improves mood and energy.',
      'icon': 'directions_run',
    },
    {
      'id': 3,
      'title': 'Medication Tracking',
      'description': 'Keep track of your medications and dosages.',
      'icon': 'medication',
    },
    {
      'id': 4,
      'title': 'Social Connection',
      'description':
          'Regular interaction reduces isolation and depression risk.',
      'icon': 'people',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'Info & Knowledge',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
                color: Theme.of(context).colorScheme.onSurface,
              ),
        ),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: CustomIconWidget(
            iconName: 'arrow_back',
            color: Theme.of(context).colorScheme.onSurface,
            size: 6.w,
          ),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 2.h),

            // Quick Tips Section
            _buildQuickTipsSection(),

            SizedBox(height: 2.h),

            // Knowledge Articles Section
            _buildKnowledgeArticlesSection(),

            SizedBox(height: 4.h),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickTipsSection() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Quick Tips',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
          ),
          SizedBox(height: 1.h),
          SizedBox(
            height: 18.h,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: quickTips.length,
              itemBuilder: (context, index) {
                final tip = quickTips[index];
                return Container(
                  width: 40.w,
                  margin: EdgeInsets.only(
                    right: index == quickTips.length - 1 ? 0 : 4.w,
                  ),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(3.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: EdgeInsets.all(2.w),
                          decoration: BoxDecoration(
                            color: Theme.of(context)
                                .colorScheme
                                .primary
                                .withValues(alpha: 0.1),
                            shape: BoxShape.circle,
                          ),
                          child: CustomIconWidget(
                            iconName: tip['icon'],
                            color: Theme.of(context).colorScheme.primary,
                            size: 6.w,
                          ),
                        ),
                        SizedBox(height: 1.h),
                        Text(
                          tip['title'],
                          style: Theme.of(context)
                              .textTheme
                              .bodyLarge
                              ?.copyWith(
                                fontWeight: FontWeight.w500,
                                color: Theme.of(context).colorScheme.onSurface,
                              ),
                        ),
                        SizedBox(height: 0.5.h),
                        Expanded(
                          child: Text(
                            tip['description'],
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSurfaceVariant,
                                    ),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 3,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildKnowledgeArticlesSection() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Knowledge Articles',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
          ),
          SizedBox(height: 2.h),
          _buildHealthCategoryRow('Heart Rate'),
          SizedBox(height: 1.h),
          _buildHealthCategoryRow('Blood Sugar'),
          SizedBox(height: 1.h),
          _buildHealthCategoryRow('Weight & BMI'),
          SizedBox(height: 1.h),
          _buildHealthCategoryRow('Healthy Diet'),
          SizedBox(height: 1.h),
          _buildHealthCategoryRow('Blood Pressure'),
          SizedBox(height: 1.h),
          _buildHealthCategoryRow('Medication Tracker'),
        ],
      ),
    );
  }

  Widget _buildHealthCategoryRow(String title) {
    return GestureDetector(
      onTap: () => _navigateToDetailPage(title),
      child: Container(
        padding: EdgeInsets.all(3.w),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w500,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Read',
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: Theme.of(context).colorScheme.onPrimary,
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                  SizedBox(width: 1.w),
                  CustomIconWidget(
                    iconName: 'arrow_forward',
                    color: Theme.of(context).colorScheme.onPrimary,
                    size: 4.w,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _navigateToDetailPage(String title) {
    // Navigate to detail page based on the category title
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => HealthCategoryDetailPage(title: title),
      ),
    );
  }
}

class HealthCategoryDetailPage extends StatelessWidget {
  final String title;

  const HealthCategoryDetailPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
                color: Theme.of(context).colorScheme.onSurface,
              ),
        ),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: CustomIconWidget(
            iconName: 'arrow_back',
            color: Theme.of(context).colorScheme.onSurface,
            size: 6.w,
          ),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Container(
          margin: EdgeInsets.all(4.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 2.h),
              Text(
                'About $title',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
              ),
              SizedBox(height: 2.h),
              Container(
                padding: EdgeInsets.all(4.w),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Text(
                  _getContentForCategory(title),
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                ),
              ),
              SizedBox(height: 3.h),
              Text(
                'Related Articles',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
              ),
              SizedBox(height: 2.h),
              ...List.generate(_getArticleCountForCategory(title),
                  (index) => _buildArticleRow(context, title, index)),
            ],
          ),
        ),
      ),
    );
  }

  String _getContentForCategory(String title) {
    switch (title) {
      case 'Heart Rate':
        return 'Heart rate, also known as pulse, is the number of times your heart beats per minute. '
            'A normal resting heart rate for adults ranges from 60 to 100 beats per minute. '
            'Factors affecting heart rate include physical activity, stress, medications, and air temperature. '
            'Monitoring your heart rate can help assess your cardiovascular fitness and overall health.';
      case 'Blood Sugar':
        return 'Blood sugar (glucose) is your body\'s main source of energy. '
            'Blood sugar levels that are too high or too low can cause serious health problems. '
            'For people without diabetes, normal blood sugar levels before meals range from 70 to 99 mg/dL. '
            'Managing blood sugar involves healthy eating, regular physical activity, and monitoring levels as directed by your healthcare provider.';
      case 'Weight & BMI':
        return 'Body Mass Index (BMI) is a measure of body fat based on height and weight. '
            'A BMI between 18.5 and 24.9 is considered normal for adults. '
            'Maintaining a healthy weight reduces the risk of chronic diseases such as diabetes, heart disease, and certain cancers. '
            'Weight management involves a balanced diet, regular exercise, and lifestyle modifications.';
      case 'Healthy Diet':
        return 'A healthy diet provides the nutrients your body needs to function properly. '
            'It includes a variety of fruits, vegetables, whole grains, lean proteins, and healthy fats. '
            'Limiting processed foods, added sugars, and sodium is important for maintaining good health. '
            'Proper nutrition supports immune function, bone health, muscle strength, and cognitive function.';
      case 'Medication Tracking':
        return 'Keeping track of your medications is essential for effective treatment and avoiding potential drug interactions. '
            'Medication tracking helps you monitor your doses, timing, and adherence. '
            'Proper medication management can improve treatment outcomes and reduce the risk of complications.';
      case 'Blood Pressure':
        return 'Blood pressure is the force of blood pushing against the walls of your arteries. '
            'Normal blood pressure is below 120/80 mm Hg. '
            'High blood pressure (hypertension) is often called the "silent killer" because it typically has no symptoms. '
            'Managing blood pressure involves a healthy diet, regular exercise, limiting alcohol, reducing stress, and taking prescribed medications.';
      default:
        return 'Detailed information about \$title will be available soon.';
    }
  }

  int _getArticleCountForCategory(String title) {
    switch (title) {
      case 'Heart Rate':
        return 17; // 17 rows for Heart Rate
      case 'Blood Sugar':
        return 13; // 13 rows for Blood Sugar
      case 'Weight & BMI':
        return 8; // 8 rows for Weight & BMI
      case 'Healthy Diet':
        return 7; // 7 rows for Healthy Diet
      case 'Medication Tracker':
        return 10; // 10 rows for Medication Tracker
      case 'Blood Pressure':
        return 18; // 18 rows for Blood Pressure
      default:
        return 16; // 16 rows for other categories
    }
  }

  Widget _buildArticleRow(BuildContext context, String category, int index) {
    // Sample data for article rows
    final Map<String, List<Map<String, dynamic>>> articleData = {
      'Heart Rate': [
        {'title': 'What is Heart rate?'},
        {'title': 'What is Arrhythmia?'},
        {'title': 'What is atrial fibrillation?'},
        {'title': 'What is angina pectoris?'},
        {'title': 'Is angina pectoris dangerous?'},
        {'title': 'What should I do to prevent angina pectoris?'},
        {'title': 'What is Resting dangerous?'},
        {'title': 'What measures help prevent tachycardia?'},
        {'title': 'What is the target heart rate?'},
        {'title': '7 eating principles to keep your heart healthy'},
        {'title': 'What Heart Rate in Children is Considered Normal?'},
        {'title': 'How to recognise a rapid heart rate in children?'},
        {'title': 'Why is the heart rate in children faster than in adults?'},
        {'title': 'What is Pediatric Arrhythmia?'},
        {'title': 'Common Types of Arrhythmias in Children'},
        {'title': 'Common Heart Conditions in Children'},
        {
          'title':
              'Should individuals with heart disease Avoid Going out in Extremely Cold Weather?'
        },
      ],
      'Blood Sugar': [
        {'title': 'How does blood sugar affect health?'},
        {'title': 'How to monitor blood sugar levels?'},
        {'title': 'What is high blood sugar?'},
        {'title': 'What are the symptoms of high blood sugar?'},
        {'title': 'Danger of high blood sugar and how to treat it ?'},
        {'title': 'Who is at risk of developing diabetes?'},
        {'title': 'What information about gestational diabetes?'},
        {'title': 'What is hypoglycemia?'},
        {'title': 'What are the symptoms of hypoglycemia?'},
        {'title': 'Who is at risk of hypoglycemia?'},
        {'title': 'How dangerous is hypoglycemia?'},
        {'title': 'How to treat hypoglycemia?'},
        {'title': 'What should you do when you experience low blood sugar?'},
      ],
      'Weight & BMI': [
        {'title': 'What is BMI?'},
        {'title': 'Meaning of BMI index'},
        {'title': 'What to do to have an ideal BMI?'},
        {'title': 'Why is it necessary to check your weight every day?'},
        {'title': 'What are the causes of obesity or being underweight?'},
        {'title': 'Bad effects of being underweight or obese?'},
        {'title': 'Exercises which are effective for weight loss.'},
        {'title': 'Healthy diet!'},
      ],
      'Healthy Diet': [
        {
          'title': 'Why is Blood pressure measurement not supported in our app?'
        },
        {
          'title':
              'What is the Relationship Between Diet and Cardiovascular Health?'
        },
        {'title': 'How Does Smoking Affect the Heart?'},
        {'title': 'Causes of Heart Disease'},
        {'title': 'Does coffee affect the Heart?'},
        {'title': 'Does Anxiety Affect the Heart?'},
        {'title': 'Does Alcohol Consumption Affect the Heart?'},
      ],
      'Medication Tracker': [
        {'title': 'Setting Medication Reminders'},
        {'title': 'Managing Multiple Medications'},
        {'title': 'Dealing with Side Effects'},
        {'title': 'Drug Interaction Warnings'},
        {'title': 'Sharing Medication Info'},
        {'title': 'Pill Identification Guide'},
        {'title': 'Safe Storage Practices'},
        {'title': 'When to Contact Your Doctor'},
        {'title': 'Tracking Medication Effectiveness'},
        {'title': 'Lifestyle Interactions'},
      ],
      'Blood Pressure': [
        {'title': 'What is blood pressure?'},
        {'title': 'Blood pressure levels'},
        {'title': 'What do the numbers mean?'},
        {'title': 'Which numbers are more important?'},
        {'title': 'Can hypertension cause problems?'},
        {'title': 'How does activity help lower your blood pressure?'},
        {'title': 'How often should you get your blood pressure checked?'},
        {
          'title':
              'Which exercises should be avoided if you have high blood pressure?'
        },
        {'title': 'High blood pressure in pregnancy'},
        {
          'title':
              'What types of medicines are used to treat high blood pressure?'
        },
        {
          'title':
              'Why does diet play an important role in managing high blood pressure?'
        },
        {'title': 'Control high blood pressure with food'},
        {
          'title': 'Why is blood pressure measurement not supported in our app?'
        },
        {'title': 'Symptoms of Low Blood Pressure'},
        {'title': 'How to Lower your Blood pressure?'},
        {'title': 'Foods that help Lower Blood Pressure'},
        {'title': 'How Low Blood Pressure Affects You'},
        {
          'title':
              'What can parents do to prevent High Blood Pressure in their children?'
        },
      ],
      'default': [
        {'title': 'Heart Health Tips'},
        {'title': 'Weight Management Strategies'},
        {'title': 'Balanced Diet Guidelines'},
        {'title': 'Exercise Recommendations'},
        {'title': 'Medication Adherence'},
        {'title': 'Preventive Care'},
        {'title': 'Mental Wellness'},
        {'title': 'Senior Health Concerns'},
        {'title': 'Family Health History'},
        {'title': 'Immunization Schedule'},
        {'title': 'Emergency Preparedness'},
        {'title': 'Accessibility Resources'},
        {'title': 'Caregiver Support'},
        {'title': 'Medication Safety'},
        {'title': 'Safety at Home'},
        {'title': 'Emergency Contacts'},
      ],
    };

    final articles = category == 'Heart Rate'
        ? articleData['Heart Rate']!
        : category == 'Blood Sugar'
            ? articleData['Blood Sugar']!
            : category == 'Weight & BMI'
                ? articleData['Weight & BMI']!
                : category == 'Healthy Diet'
                    ? articleData['Healthy Diet']!
                    : category == 'Medication Tracker'
                        ? articleData['Medication Tracker']!
                        : category == 'Blood Pressure'
                            ? articleData['Blood Pressure']!
                            : articleData['default']!;

    // Use modulo to cycle through the data if index exceeds the list length
    final article = articles[index % articles.length];

    return Container(
      margin: EdgeInsets.only(bottom: 1.5.h),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: EdgeInsets.all(3.w),
        title: Text(
          article['title'],
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w500,
                color: Theme.of(context).colorScheme.onSurface,
              ),
        ),
        trailing: CustomIconWidget(
          iconName: 'arrow_forward',
          color: Theme.of(context).colorScheme.onSurface,
          size: 5.w,
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ArticleDetailPage(
                title: article['title'],
                category: category,
              ),
            ),
          );
        },
      ),
    );
  }
}

class ArticleDetailPage extends StatelessWidget {
  final String title;
  final String category;

  const ArticleDetailPage({
    super.key,
    required this.title,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
                color: Theme.of(context).colorScheme.onSurface,
              ),
        ),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: CustomIconWidget(
            iconName: 'arrow_back',
            color: Theme.of(context).colorScheme.onSurface,
            size: 6.w,
          ),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Container(
          margin: EdgeInsets.all(4.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 2.h),
              Container(
                padding: EdgeInsets.all(4.w),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Text(
                  _getContentForArticle(title, category),
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                ),
              ),
              SizedBox(height: 3.h),
              // Action buttons for bookmark and share
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                    onPressed: () {
                      // Bookmark functionality
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Article bookmarked!'),
                          duration: const Duration(seconds: 1),
                        ),
                      );
                    },
                    icon: CustomIconWidget(
                      iconName: 'bookmark',
                      color: Theme.of(context).colorScheme.onPrimary,
                      size: 5.w,
                    ),
                    label: Text(
                      'Bookmark',
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            color: Theme.of(context).colorScheme.onPrimary,
                          ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      padding:
                          EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: () {
                      // Share functionality
                      final String content =
                          'Check out this article: $title\n\n${_getContentForArticle(title, category)}';
                      // Since we can't use the share package, we'll show a dialog with share options
                      _showShareOptions(context, title, content);
                    },
                    icon: CustomIconWidget(
                      iconName: 'share',
                      color: Theme.of(context).colorScheme.onPrimary,
                      size: 5.w,
                    ),
                    label: Text(
                      'Share',
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            color: Theme.of(context).colorScheme.onPrimary,
                          ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      padding:
                          EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 2.h),
            ],
          ),
        ),
      ),
    );
  }

  String _getContentForArticle(String title, String category) {
    // Sample content for articles - in a real app, this would come from a database or API
    final Map<String, String> articleContent = {
      // Blood Sugar articles
      'How does blood sugar affect health?':
          'Blood sugar, or glucose, is the main source of energy for your body\'s cells. Maintaining balanced blood sugar levels is crucial for overall health. When blood sugar levels are too high (hyperglycemia) or too low (hypoglycemia), it can lead to various health complications. Consistently high blood sugar levels can damage blood vessels, nerves, and organs over time, potentially leading to diabetes-related complications such as heart disease, kidney damage, eye problems, and nerve damage.',
      'How to monitor blood sugar levels?':
          'Monitoring blood sugar levels is essential for people with diabetes and can be helpful for anyone wanting to maintain optimal health. You can monitor blood sugar using a glucometer, which requires a small drop of blood from your finger. Continuous glucose monitors (CGMs) are also available, which provide real-time readings throughout the day. Regular monitoring helps you understand how food, exercise, stress, and medications affect your blood sugar levels, allowing you to make informed decisions about your health.',
      'What is high blood sugar?':
          'High blood sugar, or hyperglycemia, occurs when there is too much glucose in the blood. This can happen when the body doesn\'t produce enough insulin or can\'t use insulin effectively. Symptoms of high blood sugar include increased thirst, frequent urination, fatigue, blurred vision, and slow-healing cuts. If left untreated, chronic high blood sugar can lead to serious complications such as diabetic ketoacidosis, nerve damage, kidney disease, and cardiovascular problems.',
      'What are the symptoms of high blood sugar?':
          'Symptoms of high blood sugar (hyperglycemia) can develop gradually and may include: increased thirst, frequent urination, fatigue, blurred vision, headaches, difficulty concentrating, dry mouth, nausea, abdominal pain, and frequent infections. In severe cases, symptoms may include fruity-smelling breath, shortness of breath, and confusion. It\'s important to monitor your blood sugar regularly to catch high levels early and take appropriate action.',
      'Danger of high blood sugar and how to treat it ?':
          'Chronically high blood sugar can lead to serious health complications including heart disease, stroke, kidney damage, nerve damage, eye problems, and foot complications that may require amputation. In the short term, extremely high blood sugar can lead to diabetic ketoacidosis (DKA) or hyperosmolar hyperglycemic state (HHS), both of which are medical emergencies. Treatment involves taking prescribed medications as directed, following a healthy eating plan, staying physically active, monitoring blood sugar levels regularly, and managing stress. If you experience symptoms of very high blood sugar, contact your healthcare provider immediately.',
      'Who is at risk of developing diabetes?':
          'Several factors increase the risk of developing diabetes, including: family history of diabetes, being overweight or obese, physical inactivity, age (risk increases after 45), race and ethnicity (higher risk in African American, Hispanic, Native American, and Asian American populations), history of gestational diabetes, polycystic ovary syndrome (PCOS), high blood pressure, abnormal cholesterol levels, and history of cardiovascular disease. While some risk factors like family history and age cannot be changed, lifestyle modifications such as maintaining a healthy weight, eating a balanced diet, and staying physically active can significantly reduce your risk.',
      'What information about gestational diabetes?':
          'Gestational diabetes is a type of diabetes that develops during pregnancy, usually around the 24th to 28th week. It occurs when the body cannot produce enough insulin to meet the extra needs of pregnancy. Risk factors include being overweight before pregnancy, lack of physical activity, previous gestational diabetes, family history of diabetes, and certain medical conditions. Gestational diabetes can increase the risk of high blood pressure during pregnancy, needing a C-section, and developing type 2 diabetes later in life. Management includes monitoring blood sugar levels, following a healthy eating plan, staying physically active, and sometimes taking medications.',
      'What is hypoglycemia?':
          'Hypoglycemia is a condition where blood sugar levels drop below normal, typically below 70 mg/dL. It\'s most commonly associated with diabetes treatment but can occur in people without diabetes as well. Hypoglycemia can be dangerous if not treated promptly, as the brain relies on glucose for energy. Severe hypoglycemia can lead to seizures, loss of consciousness, and in extreme cases, death. Understanding the causes, symptoms, and treatment of hypoglycemia is crucial for anyone at risk.',
      'What are the symptoms of hypoglycemia?':
          'Symptoms of hypoglycemia can vary but commonly include: shakiness, sweating, hunger, irritability, rapid heartbeat, dizziness, difficulty concentrating, confusion, blurred vision, slurred speech, and fatigue. Severe hypoglycemia can cause seizures, loss of consciousness, and behavioral changes that might be mistaken for intoxication. Symptoms can develop quickly, sometimes within minutes, making it important to recognize and treat low blood sugar promptly.',
      'Who is at risk of hypoglycemia?':
          'People at risk of hypoglycemia include those with diabetes who take insulin or certain oral medications, individuals who skip meals or eat irregularly, people who drink alcohol heavily, those with certain medical conditions such as liver or kidney disease, and individuals who engage in intense physical activity without adequate nutrition. Even people without diabetes can experience hypoglycemia, particularly if they have underlying health conditions or take certain medications.',
      'How dangerous is hypoglycemia?':
          'Hypoglycemia can be dangerous, especially if severe or prolonged. Mild to moderate low blood sugar can usually be treated easily and causes no lasting effects. However, severe hypoglycemia can lead to seizures, loss of consciousness, coma, and in extreme cases, death. Repeated episodes of hypoglycemia can also lead to hypoglycemia unawareness, where a person no longer experiences warning symptoms, making severe episodes more likely. Prompt recognition and treatment of low blood sugar is essential to prevent complications.',
      'How to treat hypoglycemia?':
          'Treatment for hypoglycemia follows the "15-15 rule": consume 15 grams of fast-acting carbohydrates and check blood sugar after 15 minutes. Good sources of fast-acting carbs include glucose tablets, fruit juice, regular soda, honey, or candy. If blood sugar is still low after 15 minutes, repeat the treatment. Once blood sugar returns to normal, eat a meal or snack to help stabilize levels. For severe hypoglycemia where the person is unconscious, a glucagon injection may be needed, and emergency medical help should be sought.',
      'What should you do when you experience low blood sugar?':
          'When you experience low blood sugar, act quickly: 1) Check your blood sugar if possible to confirm hypoglycemia, 2) Consume 15 grams of fast-acting carbohydrates such as glucose tablets, 4 ounces of fruit juice, or 3-4 glucose gel packets, 3) Wait 15 minutes and check your blood sugar again, 4) If still low, repeat treatment, 5) Once blood sugar is normal, eat a meal or snack containing complex carbohydrates and protein to help stabilize levels. Always carry fast-acting carbohydrates with you if you\'re at risk of hypoglycemia.',

      // Weight & BMI articles
      'What is BMI?':
          'Body Mass Index (BMI) is a numerical value derived from a person\'s weight and height. It\'s used as a screening tool to categorize weight status and potential health risks. BMI is calculated by dividing a person\'s weight in kilograms by the square of their height in meters (kg/m²). While BMI doesn\'t directly measure body fat, it correlates moderately with more direct measures of body fat and is inexpensive and easy to use for large populations.',
      'Meaning of BMI index':
          'The BMI index categorizes individuals into different weight status groups: Underweight (BMI less than 18.5), Normal weight (BMI 18.5 to 24.9), Overweight (BMI 25 to 29.9), and Obese (BMI 30 or higher). These categories help healthcare providers assess potential health risks associated with weight. However, it\'s important to note that BMI doesn\'t account for muscle mass, bone density, overall body composition, or racial and sex differences, so it should be used as a screening tool rather than a diagnostic tool.',
      'What to do to have an ideal BMI?':
          'Achieving an ideal BMI typically involves maintaining a balance between calories consumed and calories burned. This can be accomplished through a combination of healthy eating habits, regular physical activity, adequate sleep, and stress management. Focus on consuming a balanced diet rich in fruits, vegetables, whole grains, lean proteins, and healthy fats while limiting processed foods, added sugars, and excessive portions. Engage in regular physical activity, including both cardiovascular exercise and strength training. Consult with healthcare professionals for personalized guidance.',
      'Why is it necessary to check your weight every day?':
          'Daily weight checking can help you stay aware of fluctuations and patterns in your weight, which can be useful for weight management. However, it\'s important to understand that daily weight can vary due to factors such as water retention, food intake, exercise, and hormonal changes. Rather than focusing on daily fluctuations, look for trends over time. Daily weighing can be motivating for some people, but it can also cause stress for others. Find a routine that works best for you and your mental health.',
      'What are the causes of obesity or being underweight?':
          'Obesity can result from a combination of genetic, behavioral, and environmental factors, including consuming more calories than burned, lack of physical activity, genetics, certain medical conditions (such as hypothyroidism), medications, stress, and lack of sleep. Being underweight can be caused by factors such as genetics, high metabolism, insufficient caloric intake, certain medical conditions (such as hyperthyroidism, diabetes, or cancer), eating disorders, digestive problems, or increased physical activity without adequate nutrition.',
      'Bad effects of being underweight or obese?':
          'Both underweight and obesity can lead to health complications. Being underweight may result in nutritional deficiencies, weakened immune system, osteoporosis, fertility issues, and increased risk of infections. Obesity is associated with increased risk of heart disease, stroke, type 2 diabetes, certain cancers, sleep apnea, osteoarthritis, liver disease, and mental health issues. Maintaining a healthy weight through balanced nutrition and regular physical activity is important for overall health and well-being.',
      'Exercises which are effective for weight loss.':
          'Effective exercises for weight loss include a combination of cardiovascular activities and strength training. Cardiovascular exercises such as brisk walking, jogging, cycling, swimming, and dancing help burn calories. Strength training exercises like weight lifting, resistance band workouts, and bodyweight exercises help build muscle, which can increase metabolism. High-intensity interval training (HIIT) combines short bursts of intense exercise with recovery periods and can be particularly effective for burning calories. The key is finding activities you enjoy to maintain consistency.',
      'Healthy diet!':
          'A healthy diet includes a variety of nutrient-dense foods from all food groups. Focus on consuming plenty of fruits and vegetables, whole grains, lean proteins, and healthy fats. Limit processed foods, added sugars, sodium, and saturated fats. Stay hydrated by drinking plenty of water throughout the day. Practice portion control and mindful eating. Plan and prepare meals in advance when possible. Consider consulting with a registered dietitian for personalized nutrition guidance based on your specific needs and health conditions.',

      // Healthy Diet articles
      'Why is Blood pressure measurement not supported in our app?':
          'Blood pressure measurement requires specialized hardware such as a blood pressure cuff and sensor, which are not integrated into mobile devices. While some smartphone cases and external devices claim to measure blood pressure, they are not as accurate or reliable as traditional blood pressure monitors. For accurate blood pressure readings, we recommend using a validated upper arm or wrist blood pressure monitor and consulting with your healthcare provider regularly for proper monitoring.',
      'What is the Relationship Between Diet and Cardiovascular Health?':
          'Diet plays a crucial role in cardiovascular health. A heart-healthy diet can help lower cholesterol levels, reduce blood pressure, and decrease the risk of heart disease and stroke. Foods rich in omega-3 fatty acids, fiber, antioxidants, and unsaturated fats support heart health, while excessive intake of saturated fats, trans fats, sodium, and added sugars can contribute to cardiovascular problems. Following dietary patterns such as the Mediterranean diet or DASH diet has been shown to improve heart health outcomes.',
      'How Does Smoking Affect the Heart?':
          'Smoking has numerous harmful effects on the heart and cardiovascular system. It damages blood vessels, increases blood pressure, reduces oxygen in the blood, and makes blood more likely to clot. Smoking also increases the risk of atherosclerosis (plaque buildup in arteries), heart attack, stroke, and peripheral artery disease. Even secondhand smoke exposure can increase cardiovascular risk. Quitting smoking is one of the most important steps you can take to improve heart health.',
      'Causes of Heart Disease':
          'Heart disease can result from a combination of factors including: atherosclerosis (plaque buildup in arteries), high blood pressure, high cholesterol, diabetes, smoking, obesity, physical inactivity, unhealthy diet, excessive alcohol consumption, stress, family history, age, and gender. Some risk factors like family history and age cannot be changed, but many lifestyle factors can be modified to reduce risk. Regular check-ups with healthcare providers can help identify and manage risk factors early.',
      'Does coffee affect the Heart?':
          'For most people, moderate coffee consumption (3-4 cups per day) is safe and may even have some health benefits. Coffee contains antioxidants and may help reduce the risk of certain diseases. However, caffeine can temporarily increase blood pressure and heart rate in some individuals. People with certain heart conditions, those sensitive to caffeine, or those with anxiety disorders may need to limit their intake. If you experience heart palpitations or other symptoms after drinking coffee, consult with your healthcare provider.',
      'Does Anxiety Affect the Heart?':
          'Yes, anxiety can significantly affect the heart. When you experience anxiety, your body releases stress hormones that can increase heart rate and blood pressure. Chronic anxiety may contribute to the development of heart disease over time. Anxiety can also lead to behaviors that increase heart disease risk, such as smoking, excessive alcohol consumption, and physical inactivity. Managing anxiety through stress reduction techniques, therapy, and when necessary, medications, can benefit both mental and cardiovascular health.',
      'Does Alcohol Consumption Affect the Heart?':
          'Alcohol consumption can have both positive and negative effects on the heart, depending on the amount consumed. Moderate alcohol consumption (up to one drink per day for women and up to two drinks per day for men) may have some heart benefits, such as raising HDL (good) cholesterol. However, excessive alcohol consumption can lead to high blood pressure, heart failure, stroke, and irregular heartbeat. Heavy drinking can also contribute to obesity and increase the risk of heart disease. If you choose to drink alcohol, do so in moderation.',

      // Default content for other articles
      'default':
          'Detailed information about this topic will be available soon. In the meantime, please consult with your healthcare provider for personalized advice regarding your health concerns.',
    };

    // Return content if available, otherwise return default content
    return articleContent[title] ?? articleContent['default']!;
  }

  void _showShareOptions(BuildContext context, String title, String content) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return Container(
          padding: EdgeInsets.all(4.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Share "$title"',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              SizedBox(height: 2.h),
              Text(
                'Choose an option to share this article:',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              SizedBox(height: 2.h),
              ListTile(
                leading: Container(
                  padding: EdgeInsets.all(3.w),
                  decoration: BoxDecoration(
                    color: Theme.of(context)
                        .colorScheme
                        .primary
                        .withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: CustomIconWidget(
                    iconName: 'content_copy',
                    color: Theme.of(context).colorScheme.primary,
                    size: 6.w,
                  ),
                ),
                title: Text(
                  'Copy to Clipboard',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                onTap: () {
                  // In a real implementation, we would copy to clipboard
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Content copied to clipboard!'),
                      duration: const Duration(seconds: 1),
                    ),
                  );
                },
              ),
              ListTile(
                leading: Container(
                  padding: EdgeInsets.all(3.w),
                  decoration: BoxDecoration(
                    color: Theme.of(context)
                        .colorScheme
                        .primary
                        .withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: CustomIconWidget(
                    iconName: 'message',
                    color: Theme.of(context).colorScheme.primary,
                    size: 6.w,
                  ),
                ),
                title: Text(
                  'Share via Message',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                onTap: () {
                  // In a real implementation, we would open messaging app
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Opening messaging app...'),
                      duration: const Duration(seconds: 1),
                    ),
                  );
                },
              ),
              ListTile(
                leading: Container(
                  padding: EdgeInsets.all(3.w),
                  decoration: BoxDecoration(
                    color: Theme.of(context)
                        .colorScheme
                        .primary
                        .withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: CustomIconWidget(
                    iconName: 'email',
                    color: Theme.of(context).colorScheme.primary,
                    size: 6.w,
                  ),
                ),
                title: Text(
                  'Share via Email',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                onTap: () {
                  // In a real implementation, we would open email app
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Opening email app...'),
                      duration: const Duration(seconds: 1),
                    ),
                  );
                },
              ),
              SizedBox(height: 2.h),
            ],
          ),
        );
      },
    );
  }
}
