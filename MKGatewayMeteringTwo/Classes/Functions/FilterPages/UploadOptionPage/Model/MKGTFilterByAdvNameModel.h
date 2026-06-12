//
//  MKGTFilterByAdvNameModel.h
//  MKGatewayMeteringTwo_Example
//
//  Created by aa on 2023/9/18.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKScannerFilterByAdvNameProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKGTFilterByAdvNameModel : NSObject<MKScannerFilterByAdvNameProtocol>

@property (nonatomic, assign)BOOL preciseMatch;

@property (nonatomic, assign)BOOL reverseFilter;

@property (nonatomic, strong)NSArray *dataList;

@end

NS_ASSUME_NONNULL_END
