//
//  MKGTConnectSuccessModel.h
//  MKGatewayMeteringTwo_Example
//
//  Created by aa on 2026/12/8.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKScannerConnectSuccessProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@class MKGTDeviceModel;
@interface MKGTConnectSuccessModel : NSObject <MKScannerConnectSuccessProtocol>

@property (nonatomic, strong)MKGTDeviceModel *deviceModel;

@end

NS_ASSUME_NONNULL_END
