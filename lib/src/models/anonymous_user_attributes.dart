import 'package:reteno_plugin/src/models/reteno_user.dart';

class AnonymousUserAttributes {
  AnonymousUserAttributes({
    this.lastName,
    this.firstName,
    this.address,
    this.fields,
    this.languageCode,
    this.marketId,
    this.timeZone,
  });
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
