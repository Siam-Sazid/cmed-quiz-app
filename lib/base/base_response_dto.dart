class BaseResponseDTO<T>{
  int? totalPages;
  int? totalElements;
  int? size;
  int? numberOfElements;
  int? number;
  bool? first;
  bool? last;
  T? content;
}