import 'quiz_models.dart';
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

import 'dart:convert';
import 'rescue_exam_payload_parts.dart';

const List<String> _rescueAnswerLabels = ['الف', 'ب', 'ج', 'د'];

List<QuizPack> _loadRescueQuizPacks() {
  final compressed = base64Decode(rescueExamDataZlibBase64);
  final decoded = ZLibDecoder().convert(compressed);
  final rawPacks = jsonDecode(utf8.decode(decoded)) as List<dynamic>;

  return rawPacks.map((rawPack) {
    final pack = rawPack as Map<String, dynamic>;
    final questions = (pack['questions'] as List<dynamic>).map((rawQuestion) {
      final row = rawQuestion as List<dynamic>;
      return <String, Object>{
        'q': row[0] as String,
        'a': _rescueAnswerLabels,
        'correct': row[1] as int,
        'sourceNo': row[2] as int,
      };
    }).toList(growable: false);

    return QuizPack(
      id: pack['id'] as String,
      title: pack['title'] as String,
      description: pack['description'] as String,
      questions: questions,
    );
  }).toList(growable: false);
}

final List<QuizPack> rescueQuizPacks = _loadRescueQuizPacks();

final List<QuizPack> quizPacks = [
  ...rescueQuizPacks,
  hseQuizPackQuizPack,
  customerServiceQuizPackQuizPack,
  receivablesQuizPackQuizPack,
  maintenanceQuizPackQuizPack,
  managementQuizPackQuizPack,
  gasIndustryQuizPackQuizPack,
  environmentalQuizPackQuizPack,
  informationSecurityQuizPackQuizPack,
  professionalEthicsQuizPackQuizPack,
  continuityQuizPackQuizPack,
  productivityQuizPackQuizPack,
  recordsManagementQuizPackQuizPack,
  qualityImprovementQuizPackQuizPack,
  teamworkQuizPackQuizPack,
  projectManagementQuizPackQuizPack,
  digitalSkillsQuizPackQuizPack,
  resourceProcurementQuizPackQuizPack,
  customerExperienceQuizPackQuizPack,
  riskManagementQuizPackQuizPack,
  changeManagementQuizPackQuizPack,
];
