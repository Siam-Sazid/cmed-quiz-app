
import 'package:cmed_user_app_flutter/data/data_provider.dart';

abstract class INotificationRemoteDataProvider extends IDataProvider{
  Future receiveNotification(String path);
  Future receiveUnseenNotificationCount(String path);
  Future updateNotification(String path);
  Future updateViewStatus(String path, query);
  Future updateNotificationAction(String path);
  Future updateNotificationCounter(String path);
  Future updateReadDurationRemote(String path);
  Future sendFCMTokenRemote(String path);
}