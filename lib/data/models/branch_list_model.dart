import 'dart:convert';

BranchListModel branchListModelFromJson(String str) =>
    BranchListModel.fromJson(json.decode(str));

String branchListModelToJson(BranchListModel data) =>
    json.encode(data.toJson());

class BranchListModel {
  bool? status;
  String? message;
  List<Branches>? branches;

  BranchListModel({this.status, this.message, this.branches});

  factory BranchListModel.fromJson(Map<String, dynamic> json) =>
      BranchListModel(
        status: json["status"],
        message: json["message"],
        branches: json["branches"] == null
            ? []
            : List<Branches>.from(
                json["branches"]!.map((x) => Branches.fromJson(x)),
              ),
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "branches": branches == null
        ? []
        : List<dynamic>.from(branches!.map((x) => x.toJson())),
  };
}

class Branches {
  int? id;
  String? name;
  int? patientsCount;
  String? location;
  String? phone;
  String? mail;
  String? address;
  String? gst;
  bool? isActive;

  Branches({
    this.id,
    this.name,
    this.patientsCount,
    this.location,
    this.phone,
    this.mail,
    this.address,
    this.gst,
    this.isActive,
  });

  factory Branches.fromJson(Map<String, dynamic> json) => Branches(
    id: json["id"],
    name: json["name"],
    patientsCount: json["patients_count"],
    location: json["location"],
    phone: json["phone"],
    mail: json["mail"],
    address: json["address"],
    gst: json["gst"],
    isActive: json["is_active"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "patients_count": patientsCount,
    "location": location,
    "phone": phone,
    "mail": mail,
    "address": address,
    "gst": gst,
    "is_active": isActive,
  };
}
