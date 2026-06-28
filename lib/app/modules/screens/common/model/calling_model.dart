class LeadsDetailsModel {
  String? leadId;
  String? age;
  String? name;
  String? city;
  String? title;
  String? notes;
  String? country;
  String? address;
  String? industry;
  String? timestamp;
  String? leadStatus;
  String? assignedTo;
  String? postalCode;
  String? leadSource;
  String? customerId;
  String? stateRegion;
  String? companyName;
  String? phoneNumber;
  String? emailAddress;
  String? contactPerson;
  String? lastContacted;
  String? nextFollowUpDate;
  String? opportunityStage;
  String? revenuePotential;
  int? totalCalls;
  int? talkingCalls;
  int? callMissed;
  int? taskMissed;
  int? meetings;
  bool?trial;
  bool?isLeadClosed;

  LeadsDetailsModel({
    this.age,
    this.leadId,
    this.name,
    this.city,
    this.title,
    this.notes,
    this.country,
    this.address,
    this.industry,
    this.timestamp,
    this.postalCode,
    this.leadStatus,
    this.leadSource,
    this.assignedTo,
    this.customerId,
    this.stateRegion,
    this.phoneNumber,
    this.companyName,
    this.emailAddress,
    this.lastContacted,
    this.contactPerson,
    this.nextFollowUpDate,
    this.opportunityStage,
    this.revenuePotential,
    this.totalCalls,
    this.talkingCalls,
    this.callMissed,
    this.taskMissed,
    this.meetings,
    this.trial,
    this.isLeadClosed
  });

  LeadsDetailsModel.fromJson(Map<String, dynamic> json) {
    age = json['age'];
    leadId = json['id'];
    name = json['name'];
    city = json['city'];
    title = json['title'];
    notes = json['notes'];
    address = json['address'];
    country = json['country'];
    industry = json['industry'];
    timestamp = json['time_stamp'];
    postalCode = json['postal_code'];
    assignedTo = json['assigned_to'];
    leadStatus = json['lead_status'];
    leadSource = json['lead_source'];
    customerId = json['customer_id'];
    stateRegion = json['state_region'];
    phoneNumber = json['phone_number'];
    companyName = json['company_name'];
    emailAddress = json['email_address'];
    contactPerson = json['contact_person'];
    lastContacted = json['last_contacted'];
    opportunityStage = json['opportunity_stage'];
    revenuePotential = json['revenue_potential'];
    nextFollowUpDate = json['next_follow_up_date'];
    totalCalls = json['total_calls'];
    talkingCalls = json['talking_calls'];
    callMissed = json['call_missed'];
    taskMissed = json['task_missed'];
    meetings = json['meetings'];
    trial = json['trial'];
    isLeadClosed = json['is_lead_closed'];
  }
  Map<String, dynamic> toMap() {
    return {
    'age':age,
    'id': leadId ,
    'name':name,
    'city':city,
    'title':title,
    'notes':notes,
    'address':address ,
    'country':country ,
    'industry':industry ,
    'time_stamp':timestamp,
    'postal_code':postalCode ,
    'assigned_to':assignedTo ,
    'lead_status':leadStatus ,
    'lead_source':leadSource ,
    'customer_id':customerId ,
   'state_region' : stateRegion ,
   'phone_number' : phoneNumber ,
   'company_name' : companyName ,
   'email_address' : emailAddress ,
   'contact_person' : contactPerson ,
   'last_contacted' : lastContacted ,
   'opportunity_stage' : opportunityStage ,
   'revenue_potential' : revenuePotential ,
   'next_follow_up_date' : nextFollowUpDate ,
   'total_calls' : totalCalls ,
   'talking_calls' : talkingCalls ,
   'call_missed' : callMissed ,
   'task_missed' : taskMissed ,
   'meetings' : meetings ,
   'trial' : trial,
      "is_lead_closed":isLeadClosed
    };
  }
}

