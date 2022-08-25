import '../../../base/base_repositroy.dart';

abstract class  INotificationBaseRepository extends IBaseRepository{
  Future receiveNotification(String path);
  Future receiveUnseenNotificationCount(String path);
  Future updateNotification(String path);
  Future updateViewStatus(String path, query);
  Future updateNotificationAction(String path);
  Future updateNotificationCounter(String path);
  Future updateReadDurationRemote(String path);
}
