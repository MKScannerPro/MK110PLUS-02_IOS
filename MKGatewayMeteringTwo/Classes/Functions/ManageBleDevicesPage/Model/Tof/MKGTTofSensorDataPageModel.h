//
//  MKGTTofSensorDataPageModel.h
//  MKGatewayMeteringTwo_Example
//
//  Created by aa on 2026/3/5.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKScannerTofSensorDataProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKGTTofSensorDataPageModel : NSObject<MKScannerTofSensorDataProtocol>

@property (nonatomic, copy)void (^receiveSensorDataBlock)(NSString *distance);

@end

NS_ASSUME_NONNULL_END
