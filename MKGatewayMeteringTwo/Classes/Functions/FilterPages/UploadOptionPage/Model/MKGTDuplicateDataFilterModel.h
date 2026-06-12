//
//  MKGTDuplicateDataFilterModel.h
//  MKGatewayMeteringTwo_Example
//
//  Created by aa on 2023/9/18.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKScannerDuplicateDataFilterProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKGTDuplicateDataFilterModel : NSObject<MKScannerDuplicateDataFilterProtocol>

/// 是否支持Strategy
@property (nonatomic, assign)BOOL supportStrategy;

/// 0:None    1:MAC   2:MAC+Data  type  3:MAC+Raw data
@property (nonatomic, assign)NSInteger rule;

@property (nonatomic, copy)NSString *time;

/// 0:Strategy1    1:Strategy2
@property (nonatomic, assign)NSInteger strategy;

@end

NS_ASSUME_NONNULL_END
