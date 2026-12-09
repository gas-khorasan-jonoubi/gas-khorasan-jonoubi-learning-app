import 'quiz_content.dart';
import 'customer_service_quiz.dart';
import 'receivables_quiz.dart';
import 'maintenance_quiz.dart';
import 'management_quiz.dart';
import 'gas_industry_quiz.dart';
import 'environmental_quiz.dart';
import 'information_security_quiz.dart';
import 'professional_ethics_quiz.dart';
import 'continuity_quiz.dart';
import 'productivity_quiz.dart';
import 'records_management_quiz.dart';
import 'quality_improvement_quiz.dart';
import 'teamwork_quiz.dart';
import 'project_management_quiz.dart';
import 'digital_skills_quiz.dart';
import 'resource_procurement_quiz.dart';
import 'customer_experience_quiz.dart';
import 'risk_management_quiz.dart';
import 'change_management_quiz.dart';
import 'quiz_models.dart';

const QuizPack rescueQuizProgressPack = QuizPack(
  id: 'rescue-1396-progress',
  title: 'نمونه سوالات آزمون کتبی امدادگران',
  description: 'بانک سؤال‌های تأییدشده آزمون امدادگران سال ۱۳۹۶؛ این بانک به‌تدریج تکمیل می‌شود.',
  questions: [
    {
      'q': 'کدام یک از موارد ذیل جزء خط‌مشی شرکت گاز است؟',
      'a': [
        'رعایت الزامات قانونی و استانداردهای ملی و بین‌المللی',
        'احترام به کارکنان و ارتقاء سطح انگیزه',
        'حفظ و مراقبت از محیط زیست و جلوگیری از آلودگی',
        'همه موارد',
      ],
      'correct': 3,
      'sourceNo': 1,
      'sourceYear': 1396,
    },
  ],
);

final List<QuizPack> rescueQuizPacks = [rescueQuizProgressPack];

final List<QuizPack> quizPacks = [
  ...rescueQuizPacks,
  hseQuizPack,
  customerServiceQuizPack,
  receivablesQuizPack,
  maintenanceQuizPack,
  managementQuizPack,
  gasIndustryQuizPack,
  environmentalQuizPack,
  informationSecurityQuizPack,
  professionalEthicsQuizPack,
  continuityQuizPack,
  productivityQuizPack,
  recordsManagementQuizPack,
  qualityImprovementQuizPack,
  teamworkQuizPack,
  projectManagementQuizPack,
  digitalSkillsQuizPack,
  resourceProcurementQuizPack,
  customerExperienceQuizPack,
  riskManagementQuizPack,
  changeManagementQuizPack,
];
