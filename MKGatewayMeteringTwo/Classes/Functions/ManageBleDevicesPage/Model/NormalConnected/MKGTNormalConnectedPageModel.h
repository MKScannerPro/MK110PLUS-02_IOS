//
//  MKGTNormalConnectedPageModel.h
//  MKGatewayMeteringTwo_Example
//
//  Created by aa on 2026/3/5.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKScannerNornalConnectedProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKGTNormalConnectedPageModel : NSObject<MKScannerNornalConnectedProtocol>

@property (nonatomic, copy)NSString *title;

@property (nonatomic, strong)NSArray <NSDictionary *>*serviceList;

/// 设备断开连接
@property (nonatomic, copy)void (^receiveDisconnectBlock)(void);

/// 操作设备的特征返回的数据
@property (nonatomic, copy)void (^receiveDeviceDatasBlock)(NSDictionary *dataDic);

@end

NS_ASSUME_NONNULL_END
