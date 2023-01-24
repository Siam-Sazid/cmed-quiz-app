class ApiConstant{
  static const int  PAGE_SIZE =  50;
  static const int  PAGE_SIZE_MEDIUM =  100;
  static const int  PAGE_SIZE_LARGE =  500;
  static const int  SMALL_PAGE_SIZE =  10;
  static const int  DEFAULT_PAGE_NUMBER =  0;
  static const int  LAST_MEASUREMENT =  10;

  static const int RESPONSE_CODE_ALREADY_EXIST =  409;
  static const int RESPONSE_CODE_TOKEN_EXPIRE =  401;
  static const int RESPONSE_CODE_OK =  200;
  static const int RESPONSE_CODE_FORBIDDEN =  403;
  static const int RESPONSE_CODE_NOT_FOUND =  404;
  static const int RESPONSE_CODE_BAD_CREDENTIAL =  400;
  static const int RESPONSE_CODE_INTERNAL_SERVER_ERROR =  500;

  static const String DESC =  'DESC';
  static const String ASC =  'ASC';
}

enum OrderEnum {
  DESC(0),
  ASC(1);

  const OrderEnum(this.id);

  final int id;

  static OrderEnum getOrder(id) {
    if(id == 1) {
      return OrderEnum.ASC;
    } else {
      return OrderEnum.DESC;
    }
  }
}