//
//  MKGTBXPCHistoricalTHDataPageModel.h
//  MKGatewayMeteringTwo_Example
//
//  Created by aa on 2026/3/4.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKScannerBXPCHistoricalTHDataProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKGTBXPCHistoricalTHDataPageModel : NSObject<MKScannerBXPCHistoricalTHDataProtocol>

@property (nonatomic, copy)void (^receiveHTDataBlock)(long long timestamp, float temperature, float humidity);

@end

NS_ASSUME_NONNULL_END
