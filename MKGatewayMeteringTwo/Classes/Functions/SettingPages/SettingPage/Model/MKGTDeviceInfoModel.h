//
//  MKGTDeviceInfoModel.h
//  MKGatewayMeteringTwo_Example
//
//  Created by aa on 2023/1/31.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKScannerDeviceInfoProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKGTDeviceInfoModel : NSObject<MKScannerDeviceInfoProtocol>

@property (nonatomic, copy)NSString *deviceName;

@property (nonatomic, copy)NSString *productMode;

@property (nonatomic, copy)NSString *manu;

@property (nonatomic, copy)NSString *hardware;

@property (nonatomic, copy)NSString *software;

@property (nonatomic, copy)NSString *wifiFirmware;

@property (nonatomic, copy)NSString *wifiStaMac;

@property (nonatomic, copy)NSString *bleFirmware;

@property (nonatomic, copy)NSString *btMac;

@end

NS_ASSUME_NONNULL_END
