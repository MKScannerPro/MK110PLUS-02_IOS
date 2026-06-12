//
//  MKGTBXPButtonCRPageModel.m
//  MKGatewayMeteringTwo_Example
//
//  Created by aa on 2026/3/4.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import "MKGTBXPButtonCRPageModel.h"

#import "MKMacroDefines.h"

#import "MKScannerDeviceModelManager.h"

#import "MKGTMQTTDataManager.h"
#import "MKGTMQTTInterface.h"

#import "MKGTManageBleDevicesManager.h"

#import "MKGTButtonDFUV2Model.h"

#import "MKGTBXPButtonCRAccDataPageModel.h"
#import "MKGTBXPButtonCRAdvParamsModel.h"
#import "MKGTBXPButtonCRAlarmEventModel.h"
#import "MKGTBXPButtonCRRemoteReminderModel.h"


@implementation MKGTBXPButtonCRPageModel

- (void)dealloc {
    NSLog(@"MKGTBXPButtonCRPageModel销毁");
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

- (instancetype)init {
    if (self = [super init]) {
        [self setupParams];
        [self addNotes];
    }
    return self;
}

- (id <MKScannerButtonDfuV2Protocol>)dfuProtocol {
    return [[MKGTButtonDFUV2Model alloc] init];
}

- (id <MKScannerRemoteReminderProtocol>)remoteReminderProtocol {
    return [[MKGTBXPButtonCRRemoteReminderModel alloc] init];
}

- (id <MKScannerAccDataProtocol>)accProtocol {
    return [[MKGTBXPButtonCRAccDataPageModel alloc] init];
}

- (id <MKScannerBXPButtonCRAlarmEventProtocol>)alarmEventProtocol {
    return [[MKGTBXPButtonCRAlarmEventModel alloc] init];
}

- (id <MKScannerBXPCAdvParamsProtocol>)advProtocol {
    return [[MKGTBXPButtonCRAdvParamsModel alloc] init];
}

- (void)clearEventCountWithType:(NSInteger)type
                       sucBlock:(void (^)(void))sucBlock
                    failedBlock:(void (^)(NSError *error))failedBlock {
    [MKGTMQTTInterface gt_clearBXPButtonCREventCountWithType:type
                                               bleMacAddress:[MKGTManageBleDevicesManager shared].bleMac
                                                  macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                       topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                    sucBlock:^(id  _Nonnull returnData) {
        if (sucBlock) {
            sucBlock();
        }
    }
                                                 failedBlock:failedBlock];
}

- (void)readDeviceDatasWithSucBlock:(void (^)(MKScannerBXPButtonCRReadModel *readModel))sucBlock
                        failedBlock:(void (^)(NSError *error))failedBlock {
    [MKGTMQTTInterface gt_readBXPButtonCRConnectedStatusWithBleMacAddress:[MKGTManageBleDevicesManager shared].bleMac
                                                               macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                                    topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                                 sucBlock:^(id  _Nonnull returnData) {
        if ([returnData[@"data"][@"result_code"] integerValue] != 0) {
            NSError *error = [[NSError alloc] initWithDomain:@"BXPBCR"
                                                        code:-999
                                                    userInfo:@{@"errorInfo":@"Read Failed"}];
            if (failedBlock) {
                failedBlock(error);
            }
            return;
        }
        MKScannerBXPButtonCRReadModel *tempModel = [[MKScannerBXPButtonCRReadModel alloc] init];
        if (returnData[@"data"][@"battery_level"]) {
            tempModel.batteryLevel = [NSString stringWithFormat:@"%@",returnData[@"data"][@"battery_level"]];
        }
        tempModel.batteryVoltage = [NSString stringWithFormat:@"%@",returnData[@"data"][@"battery_v"]];
        tempModel.singleAlarmNum = [NSString stringWithFormat:@"%@",returnData[@"data"][@"single_alarm_num"]];
        tempModel.doubleAlarmNum = [NSString stringWithFormat:@"%@",returnData[@"data"][@"double_alarm_num"]];
        tempModel.longAlarmNum = [NSString stringWithFormat:@"%@",returnData[@"data"][@"long_alarm_num"]];
        if (sucBlock) {
            sucBlock(tempModel);
        }
    }
                                                              failedBlock:failedBlock];
}

- (void)dismissBXPButtonCRAlarmStatusWithSucBlock:(void (^)(id returnData))sucBlock
                                      failedBlock:(void (^)(NSError *error))failedBlock {
    [MKGTMQTTInterface gt_dismissBXPButtonCRAlarmStatusWithBleMacAddress:[MKGTManageBleDevicesManager shared].bleMac
                                                              macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                                   topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                                sucBlock:sucBlock
                                                             failedBlock:failedBlock];
}

- (void)disconnectWithSucBlock:(void (^)(id returnData))sucBlock
                   failedBlock:(void (^)(NSError *error))failedBlock {
    [MKGTMQTTInterface gt_disconnectNormalBleDeviceWithBleMac:[MKGTManageBleDevicesManager shared].bleMac
                                                   macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                        topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                     sucBlock:sucBlock
                                                  failedBlock:failedBlock];
}

- (void)powerOffWithSucBlock:(void (^)(id returnData))sucBlock
                 failedBlock:(void (^)(NSError *error))failedBlock {
    [MKGTMQTTInterface gt_bxpBtnCRRemotePowerOffWithBleMac:[MKGTManageBleDevicesManager shared].bleMac
                                                macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                     topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                  sucBlock:sucBlock
                                               failedBlock:failedBlock];
}

- (void)readBatteryAdvModeWithSucBlock:(void (^)(NSInteger mode))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock {
    [MKGTMQTTInterface gt_bxpBtnCRReadBatteryAdvModeWithBleMac:[MKGTManageBleDevicesManager shared].bleMac
                                                    macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                         topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                      sucBlock:^(id  _Nonnull returnData) {
        if ([returnData[@"data"][@"result_code"] integerValue] != 0) {
            NSError *error = [[NSError alloc] initWithDomain:@"BXPButton"
                                                        code:-999
                                                    userInfo:@{@"errorInfo":@"Read Failed"}];
            if (failedBlock) {
                failedBlock(error);
            }
            return;
        }
        NSInteger battMode = [returnData[@"data"][@"batt_adv_mode"] integerValue];
        if (sucBlock) {
            sucBlock(battMode);
        }
    }
                                                 failedBlock:failedBlock];
}

- (void)configBatteryAdvMode:(NSInteger)mode
                    sucBlock:(void (^)(void))sucBlock
                 failedBlock:(void (^)(NSError *error))failedBlock {
    [MKGTMQTTInterface gt_bxpBtnCRConfigBatteryAdvMode:mode
                                                bleMac:[MKGTManageBleDevicesManager shared].bleMac
                                            macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                 topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                              sucBlock:^(id  _Nonnull returnData) {
        if (sucBlock) {
            sucBlock();
        }
    }
                                           failedBlock:failedBlock];
}

#pragma mark - notes
- (void)receiveDisconnect:(NSNotification *)note {
    NSDictionary *user = note.userInfo;
    if (!ValidDict(user) || !ValidStr(user[@"device_info"][@"mac"]) || ![[MKScannerDeviceModelManager shared].macAddress isEqualToString:user[@"device_info"][@"mac"]]) {
        return;
    }
    NSDictionary *dataDic = user[@"data"];
    if (![dataDic[@"mac"] isEqualToString:self.deviceBleInfo[@"data"][@"mac"]]) {
        return;
    }
    if (self.receiveDisconnectBlock) {
        self.receiveDisconnectBlock();
    }
}

#pragma mark - Private method
- (void)setupParams {
    _title = [MKScannerDeviceModelManager shared].deviceName;
    _deviceBleInfo = [MKGTManageBleDevicesManager shared].deviceBleInfo;
    
    NSString *firmware = _deviceBleInfo[@"data"][@"firmware_version"];
    firmware = [firmware stringByReplacingOccurrencesOfString:@"V" withString:@""];
    firmware = [firmware stringByReplacingOccurrencesOfString:@"." withString:@""];
    BOOL deviceV2 = ([firmware integerValue] >= 200);
    
    _supportBatteryMode = ([MKScannerDeviceModelManager shared].isV2 && deviceV2);
}

- (void)addNotes {
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(receiveDisconnect:)
                                                 name:MKGTReceiveGatewayDisconnectBXPButtonNotification
                                               object:nil];
}

@end
