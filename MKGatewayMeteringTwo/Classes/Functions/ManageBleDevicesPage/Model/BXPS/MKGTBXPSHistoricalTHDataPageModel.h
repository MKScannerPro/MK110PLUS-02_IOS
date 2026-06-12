//
//  MKGTBXPSHistoricalTHDataPageModel.h
//  MKGatewayMeteringTwo_Example
//
//  Created by aa on 2026/3/4.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKScannerBXPSHistoricalTHDataProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKGTBXPSHistoricalTHDataPageModel : NSObject<MKScannerBXPSHistoricalTHDataProtocol>

@property (nonatomic, copy) void (^receiveHTDataBlock)(NSArray <NSDictionary *>*historyList);

@end

NS_ASSUME_NONNULL_END
