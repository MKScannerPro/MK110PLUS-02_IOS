//
//  MKGTBXPButtonPageModel.h
//  MKGatewayMeteringTwo_Example
//
//  Created by aa on 2026/3/4.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKScannerBXPButtonProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKGTBXPButtonPageModel : NSObject<MKScannerBXPButtonProtocol>

@property (nonatomic, assign)BOOL isV2;

/// 对于一些新的设备，支持电池百分比和电池电量两种模式
@property (nonatomic, assign)BOOL supportBatteryMode;

@property (nonatomic, copy)NSString *title;

@property (nonatomic, strong)NSDictionary *deviceBleInfo;

/// 设备断开连接
@property (nonatomic, copy)void (^receiveDisconnectBlock)(void);

@end

NS_ASSUME_NONNULL_END
