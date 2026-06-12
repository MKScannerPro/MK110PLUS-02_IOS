//
//  MKGTBXPTRemoteReminderPageModel.m
//  MKGatewayMeteringTwo_Example
//
//  Created by aa on 2026/3/5.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import "MKGTBXPTRemoteReminderPageModel.h"

#import "MKMacroDefines.h"

#import "MKScannerDeviceModelManager.h"

#import "MKGTMQTTDataManager.h"
#import "MKGTMQTTInterface.h"

#import "MKGTManageBleDevicesManager.h"

@implementation MKGTBXPTRemoteReminderPageModel

- (instancetype)init {
    if (self = [super init]) {
        _supportBuzzer = NO;
    }
    return self;
}

- (void)ledRemoteReminderWithColor:(NSInteger)color
                      blinkingTime:(NSInteger)blinkingTime
                  blinkingInterval:(NSInteger)blinkingInterval
                          sucBlock:(void (^)(void))sucBlock
                       failedBlock:(void (^)(NSError *error))failedBlock {
    [MKGTMQTTInterface gt_bxpBXPTLedRemoteReminderWithBleMac:[MKGTManageBleDevicesManager shared].bleMac
                                                       color:color
                                                blinkingTime:blinkingTime
                                            blinkingInterval:blinkingInterval
                                                  macAddress:[MKScannerDeviceModelManager shared].macAddress
                                                       topic:[MKScannerDeviceModelManager shared].subscribedTopic
                                                    sucBlock:^(id  _Nonnull returnData) {
        if (sucBlock) {
            sucBlock();
        }
    }
                                                 failedBlock:failedBlock];
}

@end
