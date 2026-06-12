//
//  MKGTBXPSPageModel.m
//  MKGatewayMeteringTwo_Example
//
//  Created by aa on 2026/3/4.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import "MKGTBXPSPageModel.h"

#import "MKMacroDefines.h"

#import "MKScannerDeviceModelManager.h"

#import "MKGTMQTTDataManager.h"
#import "MKGTMQTTInterface.h"

#import "MKGTManageBleDevicesManager.h"

#import "MKGTButtonDFUV2Model.h"

#import "MKGTBXPSAccDataPageModel.h"
#import "MKGTBXPSAdvParamsModel.h"
#import "MKGTBXPSHallCountPageModel.h"
#import "MKGTBXPSHistoricalTHDataPageModel.h"
#import "MKGTBXPSRealTimeTHDataPageModel.h"
#import "MKGTBXPSRemoteReminderModel.h"
#import "MKGTBXPSTHDataSampleRateModel.h""


@implementation MKGTBXPSPageModel

- (void)dealloc {
    NSLog(@"MKGTBXPSPageModel销毁");
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

- (instancetype)init {
    if (self = [super init]) {
        _title = [MKScannerDeviceModelManager shared].deviceName;
        _deviceBleInfo = [MKGTManageBleDevicesManager shared].deviceBleInfo;
        _supportBatteryMode = YES;
        [self addNotes];
    }
    return self;
}

- (id <MKScannerButtonDfuV2Protocol>)dfuProtocol {
    return [[MKGTButtonDFUV2Model alloc] init];
}

- (id <MKScannerRealTimeTHDataProtocol>)realTimeTHDataProtocol {
    return [[MKGTBXPSRealTimeTHDataPageModel alloc] init];
}

- (id <MKScannerBXPSHistoricalTHDataProtocol>)historicalTHDataProtocol {
    return [[MKGTBXPSHistoricalTHDataPageModel alloc] init];
}

- (id <MKScannerAccDataProtocol>)accProtocol {
    return [[MKGTBXPSAccDataPageModel alloc] init];
}

- (id <MKScannerTHDataSampleRateProtocol>)sampleRateProtocol {
    return [[MKGTBXPSTHDataSampleRateModel alloc] init];
}

- (id <MKScannerBXPSHallCountProtocol>)hallCountProtocol {
    return [[MKGTBXPSHallCountPageModel alloc] init];
}

- (id <MKScannerBXPSReminderProtocol>)remoteReminderProtocol {
    return [[MKGTBXPSRemoteReminderModel alloc] init];
}

- (id <MKScannerBXPSAdvParamsProtocol>)advProtocol {
    return [[MKGTBXPSAdvParamsModel alloc] init];
}


- (void)readDeviceDatasWithSucBlock:(void (^)(MKScannerBXPSReadModel *readModel))sucBlock
                        failedBlock:(void (^)(NSError *error))failedBlock {
    [MKGTMQTTInterface gt_readBXPSConnectedStatusWithBleMacAddress:[MKGTManageBleDevicesManager shared].bleMac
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
        MKScannerBXPSReadModel *tempModel = [[MKScannerBXPSReadModel alloc] init];
        if (returnData[@"data"][@"battery_level"]) {
            tempModel.batteryLevel = [NSString stringWithFormat:@"%@",returnData[@"data"][@"battery_level"]];
        }
        tempModel.batteryVoltage = [NSString stringWithFormat:@"%@",returnData[@"data"][@"battery_v"]];
        
        if (sucBlock) {
            sucBlock(tempModel);
        }
    }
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
    [MKGTMQTTInterface gt_bxpBXPSPowerOffWithBleMac:[MKGTManageBleDevicesManager shared].bleMac
                                         macAddress:[MKScannerDeviceModelManager shared].macAddress
                                              topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                           sucBlock:sucBlock
                                        failedBlock:failedBlock];
}

- (void)readBatteryAdvModeWithSucBlock:(void (^)(NSInteger mode))sucBlock
                           failedBlock:(void (^)(NSError *error))failedBlock {
    [MKGTMQTTInterface gt_readBXPSBatteryAdvModeWithBleMac:[MKGTManageBleDevicesManager shared].bleMac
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
    [MKGTMQTTInterface gt_configBXPSBatteryAdvMode:mode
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

- (void)addNotes {
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(receiveDisconnect:)
                                                 name:MKGTReceiveGatewayDisconnectBXPButtonNotification
                                               object:nil];
}

@end
