part of common;

enum UserRole {
  @JsonValue('SUPER_ADMIN')
  superAdmin,
  @JsonValue('ADMIN')
  admin,
  @JsonValue('SELLER')
  seller,
  @JsonValue('BUYER')
  buyer,
  @JsonValue('USER')
  user,
}
