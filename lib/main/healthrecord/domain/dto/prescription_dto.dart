// import 'package:cmed_user_app_flutter/base/base_dto.dart';
// import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/complaint_dto.dart';
// import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/patient_allergic_history_dto.dart';
// import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/patient_family_history_dto.dart';
// import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/patient_personal_dto.dart';
//
// import 'medication_dto.dart';
// import 'prescription_and _lab_report_base_dto.dart';
//
// class PrescriptionDTO extends PrescriptionAndLabReportBaseDto {
//   int? patientId;
//   String? patientUUID;
//   String? patientName;
//   String? patientPhone;
//   int? doctorId;
//   String? doctorUUID;
//   String? doctorName;
//   String? doctorPhone;
//   String? doctorBMDC;
//   String? doctorDegree;
//   String? doctorDesignation;
//   String? doctorTraining;
//   String? pulseRate;
//   String? anaemia;
//   String? oedema;
//   String? dehydration;
//   String? jaundice;
//   String? swellingFeetLegs;
//   String? swellingFaceEye;
//   String? feetExam;
//   String? thrushInfection;
//   String? bloodPressure;
//   String? heart;
//   String? lung;
//   String? abdomen;
//   String? cyanosis;
//   String? lymphNode;
//   String? specialNotes;
//   String? heartDescription;
//   String? lungDescription;
//   String? nextVisit;
//   int? nextVisitDate;
//
//   // Null? customMedicines;
//   // Null? customMedicalAdvices;
//   List<MedicationDTO>? medications;
//  // List<ComplaintDTO>? complaints;
//
//   // Null? comorbidity;
//   // Null? medicalInvestigations;
//   // Null? medicalAdvices;
//   // Null? diagnoses;
//   // Null? provisionalDiagnoses;
//   String? temperature;
//   String? respiratoryRate;
//   String? height;
//   String? weight;
//   String? bmi;
//   String? onExaminationOthers;
//   String? systematicExaminationOther;
//   String? doctorSignature;
//   String? suggestions;
//   String? referReason;
//   int? referTo;
//   String? referPlace;
//   String? ticketNo;
//   String? drugHistory;
//   String? menstruationCycle;
//   String? menstruationFlow;
//   String? menstruationPeriod;
//   int? menstruationLmpDate;
//   int? obsLmp;
//   int? obsEdd;
//   String? obsPara;
//   String? obsGravida;
//   String? obsAlc;
//   String? obsPvExam;
//   String? obsContraceptiveType;
//   bool? sendSmsReport;
//   String? greetingMessage;
//   String? downloadAppUrl;
//   int? companyId;
//   int? completedDuration;
//   int? patientWaitingDuration;
//   String? chiefComplaintAdditionalNote;
//   String? drugHistoryAdditionalNote;
//   String? diagnosisAdditionalNote;
//   PatientPersonalHistoryDTO? patientPersonalHistory;
//   PatientAllergicHistoryDTO? patientAllergicHistory;
//   PatientFamilyHistoryDTO? patientFamilyHistory;
//   int? createdById;
//   int? id;
//   String? uuid;
//   @override
//   int? createdAt;
//   int? lastUpdated;
//
//   PrescriptionDTO(
//       {this.patientId,
//       this.patientUUID,
//       this.patientName,
//       this.patientPhone,
//       this.doctorId,
//       this.doctorUUID,
//       this.doctorName,
//       this.doctorPhone,
//       this.doctorBMDC,
//       this.doctorDegree,
//       this.doctorDesignation,
//       this.doctorTraining,
//       this.pulseRate,
//       this.anaemia,
//       this.oedema,
//       this.dehydration,
//       this.jaundice,
//       this.swellingFeetLegs,
//       this.swellingFaceEye,
//       this.feetExam,
//       this.thrushInfection,
//       this.bloodPressure,
//       this.heart,
//       this.lung,
//       this.abdomen,
//       this.cyanosis,
//       this.lymphNode,
//       this.specialNotes,
//       this.heartDescription,
//       this.lungDescription,
//       this.nextVisit,
//       this.nextVisitDate,
//       this.medications,
//       this.complaints,
//       this.temperature,
//       this.respiratoryRate,
//       this.height,
//       this.weight,
//       this.bmi,
//       this.onExaminationOthers,
//       this.systematicExaminationOther,
//       this.doctorSignature,
//       this.suggestions,
//       this.referReason,
//       this.referTo,
//       this.referPlace,
//       this.ticketNo,
//       this.drugHistory,
//       this.menstruationCycle,
//       this.menstruationFlow,
//       this.menstruationPeriod,
//       this.menstruationLmpDate,
//       this.obsLmp,
//       this.obsEdd,
//       this.obsPara,
//       this.obsGravida,
//       this.obsAlc,
//       this.obsPvExam,
//       this.obsContraceptiveType,
//       this.sendSmsReport,
//       this.greetingMessage,
//       this.downloadAppUrl,
//       this.companyId,
//       this.completedDuration,
//       this.patientWaitingDuration,
//       this.chiefComplaintAdditionalNote,
//       this.drugHistoryAdditionalNote,
//       this.diagnosisAdditionalNote,
//       this.patientPersonalHistory,
//       this.patientAllergicHistory,
//       this.patientFamilyHistory,
//       this.createdById,
//       this.id,
//       this.uuid,
//       this.createdAt,
//       this.lastUpdated});
//
//   PrescriptionDTO.fromJson(Map<String, dynamic> json) {
//     patientId = json['patientId'];
//     patientUUID = json['patientUUID'];
//     patientName = json['patientName'];
//     patientPhone = json['patientPhone'];
//     doctorId = json['doctorId'];
//     doctorUUID = json['doctorUUID'];
//     doctorName = json['doctorName'];
//     doctorPhone = json['doctorPhone'];
//     doctorBMDC = json['doctorBMDC'];
//     doctorDegree = json['doctorDegree'];
//     doctorDesignation = json['doctorDesignation'];
//     doctorTraining = json['doctorTraining'];
//     pulseRate = json['pulseRate'];
//     anaemia = json['anaemia'];
//     oedema = json['oedema'];
//     dehydration = json['dehydration'];
//     jaundice = json['jaundice'];
//     swellingFeetLegs = json['swellingFeetLegs'];
//     swellingFaceEye = json['swellingFaceEye'];
//     feetExam = json['feetExam'];
//     thrushInfection = json['thrushInfection'];
//     bloodPressure = json['bloodPressure'];
//     heart = json['heart'];
//     lung = json['lung'];
//     abdomen = json['abdomen'];
//     cyanosis = json['cyanosis'];
//     lymphNode = json['lymphNode'];
//     specialNotes = json['specialNotes'];
//     heartDescription = json['heartDescription'];
//     lungDescription = json['lungDescription'];
//     nextVisit = json['nextVisit'];
//     nextVisitDate = json['nextVisitDate'];
//     // customMedicines = json['customMedicines'];
//     // customMedicalAdvices = json['customMedicalAdvices'];
//     if (json['medications'] != null) {
//       medications = <MedicationDTO>[];
//       json['medications'].forEach((v) {
//         medications!.add(MedicationDTO.fromJson(v));
//       });
//     }
//     if (json['complaints'] != null) {
//       complaints = <ComplaintDTO>[];
//       json['complaints'].forEach((v) {
//         complaints!.add(ComplaintDTO.fromJson(v));
//       });
//     }
//     // comorbidity = json['comorbidity'];
//     // medicalInvestigations = json['medicalInvestigations'];
//     // medicalAdvices = json['medicalAdvices'];
//     // diagnoses = json['diagnoses'];
//     // provisionalDiagnoses = json['provisionalDiagnoses'];
//     temperature = json['temperature'];
//     respiratoryRate = json['respiratoryRate'];
//     height = json['height'];
//     weight = json['weight'];
//     bmi = json['bmi'];
//     onExaminationOthers = json['onExaminationOthers'];
//     systematicExaminationOther = json['systematicExaminationOther'];
//     doctorSignature = json['doctorSignature'];
//     suggestions = json['suggestions'];
//     referReason = json['referReason'];
//     referTo = json['referTo'];
//     referPlace = json['referPlace'];
//     ticketNo = json['ticketNo'];
//     drugHistory = json['drugHistory'];
//     menstruationCycle = json['menstruationCycle'];
//     menstruationFlow = json['menstruationFlow'];
//     menstruationPeriod = json['menstruationPeriod'];
//     menstruationLmpDate = json['menstruationLmpDate'];
//     obsLmp = json['obsLmp'];
//     obsEdd = json['obsEdd'];
//     obsPara = json['obsPara'];
//     obsGravida = json['obsGravida'];
//     obsAlc = json['obsAlc'];
//     obsPvExam = json['obsPvExam'];
//     obsContraceptiveType = json['obsContraceptiveType'];
//     sendSmsReport = json['sendSmsReport'];
//     greetingMessage = json['greetingMessage'];
//     downloadAppUrl = json['downloadAppUrl'];
//     companyId = json['companyId'];
//     completedDuration = json['completedDuration'];
//     patientWaitingDuration = json['patientWaitingDuration'];
//     chiefComplaintAdditionalNote = json['chiefComplaintAdditionalNote'];
//     drugHistoryAdditionalNote = json['drugHistoryAdditionalNote'];
//     diagnosisAdditionalNote = json['diagnosisAdditionalNote'];
//
//     patientPersonalHistory = json['patientPersonalHistory'] != null
//         ? PatientPersonalHistoryDTO.fromJson(json['patientPersonalHistory'])
//         : null;
//
//     patientAllergicHistory = json['patientAllergicHistory'] != null
//         ? PatientAllergicHistoryDTO.fromJson(json['patientAllergicHistory'])
//         : null;
//
//     patientFamilyHistory = json['patientFamilyHistory'] != null
//         ? PatientFamilyHistoryDTO.fromJson(json['patientFamilyHistory'])
//         : null;
//
//     createdById = json['created_by_id'];
//     id = json['id'];
//     uuid = json['uuid'];
//     createdAt = json['created_at'];
//     lastUpdated = json['last_updated'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['patientId'] = patientId;
//     data['patientUUID'] = patientUUID;
//     data['patientName'] = patientName;
//     data['patientPhone'] = patientPhone;
//     data['doctorId'] = doctorId;
//     data['doctorUUID'] = doctorUUID;
//     data['doctorName'] = doctorName;
//     data['doctorPhone'] = doctorPhone;
//     data['doctorBMDC'] = doctorBMDC;
//     data['doctorDegree'] = doctorDegree;
//     data['doctorDesignation'] = doctorDesignation;
//     data['doctorTraining'] = doctorTraining;
//     data['pulseRate'] = pulseRate;
//     data['anaemia'] = anaemia;
//     data['oedema'] = oedema;
//     data['dehydration'] = dehydration;
//     data['jaundice'] = jaundice;
//     data['swellingFeetLegs'] = swellingFeetLegs;
//     data['swellingFaceEye'] = swellingFaceEye;
//     data['feetExam'] = feetExam;
//     data['thrushInfection'] = thrushInfection;
//     data['bloodPressure'] = bloodPressure;
//     data['heart'] = heart;
//     data['lung'] = lung;
//     data['abdomen'] = abdomen;
//     data['cyanosis'] = cyanosis;
//     data['lymphNode'] = lymphNode;
//     data['specialNotes'] = specialNotes;
//     data['heartDescription'] = heartDescription;
//     data['lungDescription'] = lungDescription;
//     data['nextVisit'] = nextVisit;
//     data['nextVisitDate'] = nextVisitDate;
//     // data['customMedicines'] = customMedicines;
//     // data['customMedicalAdvices'] = customMedicalAdvices;
//     if (medications != null) {
//       data['medications'] = medications!.map((v) => v.toJson()).toList();
//     }
//     if (complaints != null) {
//       data['complaints'] = complaints!.map((v) => v.toJson()).toList();
//     }
//     // data['comorbidity'] = comorbidity;
//     // data['medicalInvestigations'] = medicalInvestigations;
//     // data['medicalAdvices'] = medicalAdvices;
//     // data['diagnoses'] = diagnoses;
//     // data['provisionalDiagnoses'] = provisionalDiagnoses;
//     data['temperature'] = temperature;
//     data['respiratoryRate'] = respiratoryRate;
//     data['height'] = height;
//     data['weight'] = weight;
//     data['bmi'] = bmi;
//     data['onExaminationOthers'] = onExaminationOthers;
//     data['systematicExaminationOther'] = systematicExaminationOther;
//     data['doctorSignature'] = doctorSignature;
//     data['suggestions'] = suggestions;
//     data['referReason'] = referReason;
//     data['referTo'] = referTo;
//     data['referPlace'] = referPlace;
//     data['ticketNo'] = ticketNo;
//     data['drugHistory'] = drugHistory;
//     data['menstruationCycle'] = menstruationCycle;
//     data['menstruationFlow'] = menstruationFlow;
//     data['menstruationPeriod'] = menstruationPeriod;
//     data['menstruationLmpDate'] = menstruationLmpDate;
//     data['obsLmp'] = obsLmp;
//     data['obsEdd'] = obsEdd;
//     data['obsPara'] = obsPara;
//     data['obsGravida'] = obsGravida;
//     data['obsAlc'] = obsAlc;
//     data['obsPvExam'] = obsPvExam;
//     data['obsContraceptiveType'] = obsContraceptiveType;
//     data['sendSmsReport'] = sendSmsReport;
//     data['greetingMessage'] = greetingMessage;
//     data['downloadAppUrl'] = downloadAppUrl;
//     data['companyId'] = companyId;
//     data['completedDuration'] = completedDuration;
//     data['patientWaitingDuration'] = patientWaitingDuration;
//     data['chiefComplaintAdditionalNote'] = chiefComplaintAdditionalNote;
//     data['drugHistoryAdditionalNote'] = drugHistoryAdditionalNote;
//     data['diagnosisAdditionalNote'] = diagnosisAdditionalNote;
//     data['patientPersonalHistory'] = patientPersonalHistory;
//     data['patientAllergicHistory'] = patientAllergicHistory;
//     data['patientFamilyHistory'] = patientFamilyHistory;
//     data['created_by_id'] = createdById;
//     data['id'] = id;
//     data['uuid'] = uuid;
//     data['created_at'] = createdAt;
//     data['last_updated'] = lastUpdated;
//     return data;
//   }
//
//   static List<PrescriptionDTO> listFromJson(list) =>
//       List<PrescriptionDTO>.from(list.map((x) => PrescriptionDTO.fromJson(x)));
//
//   @override
//   int getItemType() {
//     return PrescriptionAndLabReportBaseDto.VIEW_TYPE_PRESCRIPTION;
//   }
// }
//
// const String PRESCRIPTION = "PRESCRIPTION";
