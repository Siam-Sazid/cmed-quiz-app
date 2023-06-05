enum PaymentStatusEnum{
  PAYMENT_SUCCESS("0000", "Telemedicine request is successful, Doctor will call back."),
  ERROR_DUPLICATE_TRANSACTION("2029", "Duplicate for All Transactions."),
  ERROR_DURING_PAYMENT_EXECUTION("5001", "Error during payment execution."),
  PAYMENT_CANCELLED("4001", "Payment cancelled at the user end."),
  PAYMENT_FAILED("4002", "Payment failed at the user end.");

  const PaymentStatusEnum( this.code,this.message);
  final String code;
  final String message;
}

enum ReferralStatusEnum {
  REFERRAL_SUCCESSFUL("REF0000", "Referral successful"),
  REFERRAL_FAILED("REF0001", "Referral unsuccessful");

  const ReferralStatusEnum( this.code,this.message);
  final String code;
  final String message;
}

enum CMEDEnum {
  SUCCESS("CMED0000", "");

  const CMEDEnum( this.code,this.message);
  final String code;
  final String message;
}