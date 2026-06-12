//
//  MKGTDataParsingPageModel.m
//  MKGatewayMeteringTwo_Example
//
//  Created by aa on 2026/6/11.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import "MKGTDataParsingPageModel.h"

#import "MKMacroDefines.h"

#import "MKScannerDeviceModelManager.h"

#import "MKGTMQTTInterface.h"

@interface MKGTDataParsingPageModel ()

@property (nonatomic, strong)dispatch_queue_t readQueue;

@property (nonatomic, strong)dispatch_semaphore_t semaphore;

@end

@implementation MKGTDataParsingPageModel

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.readQueue, ^{
        if (![self readDataParsingSetting]) {
            [self operationFailedBlockWithMsg:@"Read Data Error" block:failedBlock];
            return;
        }
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    });
}

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.readQueue, ^{
        if (![self configDataParsingSetting]) {
            [self operationFailedBlockWithMsg:@"Setup failed!" block:failedBlock];
            return;
        }
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    });
}

#pragma mark - interface
- (BOOL)readDataParsingSetting {
    __block BOOL success = NO;
    [MKGTMQTTInterface gt_readDataParsingSettingWithMacAddress:[MKScannerDeviceModelManager shared].macAddress topic:[MKScannerDeviceModelManager shared].subscribedTopic sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.iBeacon = [returnData[@"data"][@"iBeacon_switch"] boolValue];
        self.uid = [returnData[@"data"][@"eddystone_uid_switch"] boolValue];
        self.tlm = [returnData[@"data"][@"eddystone_tlm_switch"] boolValue];
        self.url = [returnData[@"data"][@"eddystone_url_switch"] boolValue];
        self.acc = [returnData[@"data"][@"bxp_acc_switch"] boolValue];
        self.th = [returnData[@"data"][@"bxp_th_switch"] boolValue];
        self.deviceInfo = [returnData[@"data"][@"bxp_devinfo_switch"] boolValue];
        self.button = [returnData[@"data"][@"bxp_button_switch"] boolValue];
        self.sensor = [returnData[@"data"][@"bxp_tag&sensor_switch"] boolValue];
        self.pir = [returnData[@"data"][@"mk_pir_switch"] boolValue];
        self.tof = [returnData[@"data"][@"mk_tof_switch"] boolValue];
        self.nanoBeacon = [returnData[@"data"][@"nanobeacon_info_switch"] boolValue];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configDataParsingSetting {
    __block BOOL success = NO;
    [MKGTMQTTInterface gt_configDataParsingSetting:self macAddress:[MKScannerDeviceModelManager shared].macAddress topic:[MKScannerDeviceModelManager shared].subscribedTopic sucBlock:^(id  _Nonnull returnData) {
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

#pragma mark - private method
- (void)operationFailedBlockWithMsg:(NSString *)msg block:(void (^)(NSError *error))block {
    moko_dispatch_main_safe(^{
        NSError *error = [[NSError alloc] initWithDomain:@"filterUIDParams"
                                                    code:-999
                                                userInfo:@{@"errorInfo":msg}];
        block(error);
    })
}

#pragma mark - getter
- (dispatch_semaphore_t)semaphore {
    if (!_semaphore) {
        _semaphore = dispatch_semaphore_create(0);
    }
    return _semaphore;
}

- (dispatch_queue_t)readQueue {
    if (!_readQueue) {
        _readQueue = dispatch_queue_create("dataParsingSettingQueue", DISPATCH_QUEUE_SERIAL);
    }
    return _readQueue;
}

@end
