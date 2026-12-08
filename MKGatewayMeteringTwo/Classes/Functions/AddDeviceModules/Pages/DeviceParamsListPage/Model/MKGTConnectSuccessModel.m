//
//  MKGTConnectSuccessModel.m
//  MKGatewayMeteringTwo_Example
//
//  Created by aa on 2026/12/8.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import "MKGTConnectSuccessModel.h"

#import "MKMacroDefines.h"

#import "MKGTDeviceModel.h"

#import "MKScannerDeviceDatabaseManager.h"

@implementation MKGTConnectSuccessModel

#pragma mark - MKScannerConnectSuccessProtocol
- (NSString *)deviceName {
    return SafeStr(self.deviceModel.deviceName);
}

- (void)setDeviceName:(NSString *)deviceName {
    self.deviceModel.deviceName = SafeStr(deviceName);
}

- (void)saveDeviceWithSucBlock:(void (^)(void))sucBlock
                   failedBlock:(void (^)(NSError *error))failedBlock {
    [MKScannerDeviceDatabaseManager insertDeviceList:@[self.deviceModel]
                                          config:[MKGTDeviceModel dbConfig]
                                        sucBlock:sucBlock
                                     failedBlock:failedBlock];
}

- (NSString *)backViewControllerClassName {
    return @"MKGTDeviceListController";
}

- (NSString *)addDeviceSuccessNotificationName {
    return @"mk_gt_addNewDeviceSuccessNotification";
}

- (id)deviceModelForNotification {
    MKGTDeviceModel *deviceModel = [[MKGTDeviceModel alloc] init];
    deviceModel.deviceType = self.deviceModel.deviceType;
    deviceModel.clientID = self.deviceModel.clientID;
    deviceModel.deviceName = self.deviceModel.deviceName;
    deviceModel.subscribedTopic = self.deviceModel.subscribedTopic;
    deviceModel.publishedTopic = self.deviceModel.publishedTopic;
    deviceModel.macAddress = self.deviceModel.macAddress;
    deviceModel.lwtStatus = self.deviceModel.lwtStatus;
    deviceModel.lwtTopic = self.deviceModel.lwtTopic;
    deviceModel.onLineState = MKScannerDeviceModelStateOnline;
    return deviceModel;
}

@end
