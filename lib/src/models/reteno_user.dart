import 'dart:core';

class RetenoUser {
  RetenoUser({
    this.subscriptionKeys,
    this.userAttributes,
    this.groupNamesExclude,
    this.groupNamesInclude,
  });

  final UserAttributes? userAttributes;
  final List<String>? subscriptionKeys;
  final List<String>? groupNamesInclude;
  final List<String>? groupNamesExclude;

  Map<String, dynamic> toMap() {
    return {
      'userAttributes': userAttributes?.toMap(),
      'subscriptionKeys': subscriptionKeys,
      'groupNamesInclude': groupNamesInclude,
      'groupNamesExclude': groupNamesExclude,
    };
  }
}

class UserAttributes {
  UserAttributes({
    this.lastName,
    this.firstName,
    this.address,
    this.email,
    this.fields,
    this.languageCode,
    this.marketId,
    this.phone,
    this.timeZone,
  });
  final String? phone;
  final String? email;
  final String? firstName;
  final String? lastName;

  /// Language in RFC 5646 format with an ISO 639-1 language and a region,
  /// e.g. `de-AT`.
  ///
  /// On Android a code without a region (`de`, `de_AT`) is dropped with a
  /// warning and the other attributes are still saved. A valid code also
  /// becomes the device language until `Reteno().useDeviceLanguage()`.
  final String? languageCode;
  final String? marketId;
  final String? timeZone;
  final Address? address;
  final List<UserCustomField>? fields;

  Map<String, dynamic> toMap() {
    return {
      'phone': phone,
      'email': email,
      'firstName': firstName,
      'lastName': lastName,
      'languageCode': languageCode,
      'marketId': marketId,
      'timeZone': timeZone,
      'address': address?.toMap(),
      'fields': fields?.map((e) => e.toMap()).toList(),
    };
  }
}

class Address {
  Address({
    this.address,
    this.postcode,
    this.region,
    this.town,
  });
  final String? region;
  final String? town;
  final String? address;
  final String? postcode;

  Map<String, dynamic> toMap() {
    return {
      'region': region,
      'town': town,
      'address': address,
      'postcode': postcode,
    };
  }
}

class UserCustomField {
  UserCustomField({
    required this.key,
    this.value,
  });
  final String key;
  final String? value;

  Map<String, dynamic> toMap() {
    return {'key': key, 'value': value};
  }
}
