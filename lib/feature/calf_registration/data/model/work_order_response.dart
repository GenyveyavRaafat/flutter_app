class WorkOrderResponse {
  final String orderCode;
  final List<Client> clients;
  final List<CowType> cowTypes;
  final List<Supplier> suppliers;
  final bool isEmpty;
  final String orderId;

  WorkOrderResponse({
    required this.orderCode,
    required this.clients,
    required this.cowTypes,
    required this.suppliers,
    required this.isEmpty,
    required this.orderId,
  });

  factory WorkOrderResponse.fromJson(Map<String, dynamic> json) {
    return WorkOrderResponse(
      orderCode: json['order_code'],
      clients: List<Client>.from(json['clients'].map((x) => Client.fromJson(x))),
      cowTypes: List<CowType>.from(json['cow_types'].map((x) => CowType.fromJson(x))),
      suppliers: List<Supplier>.from(json['suppliers'].map((x) => Supplier.fromJson(x))),
      isEmpty: json['isEmpty'],
      orderId: json['order_id'],
    );
  }
}

class Client {
  final String clientId;
  final String clientName;
  final String clientCode;

  Client({required this.clientId, required this.clientName, required this.clientCode});

  factory Client.fromJson(Map<String, dynamic> json) => Client(
    clientId: json['clientId'],
    clientName: json['clientName'],
    clientCode: json['clientCode'],
  );
}

class CowType {
  final String cowTypeId;
  final String cowType;
  final String cowTypeCode;

  CowType({required this.cowTypeId, required this.cowType, required this.cowTypeCode});

  factory CowType.fromJson(Map<String, dynamic> json) => CowType(
    cowTypeId: json['cowTypeId'],
    cowType: json['cowType'],
    cowTypeCode: json['cowTypeCode'],
  );
}

class Supplier {
  final String supplierId;
  final String supplierName;
  final String supplierCode;

  Supplier({required this.supplierId, required this.supplierName, required this.supplierCode});

  factory Supplier.fromJson(Map<String, dynamic> json) => Supplier(
    supplierId: json['supplierId'],
    supplierName: json['supplierName'],
    supplierCode: json['supplierCode'],
  );
}
