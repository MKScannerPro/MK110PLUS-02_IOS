//
//  MKGTNetworkStatusModel.h
//  MKGatewayMeteringTwo_Example
//
//  Created by aa on 2023/9/18.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKScannerNetworkStatusProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKGTNetworkStatusModel : NSObject<MKScannerNetworkStatusProtocol>

@property (nonatomic, copy)NSString *interval;

@end

NS_ASSUME_NONNULL_END
