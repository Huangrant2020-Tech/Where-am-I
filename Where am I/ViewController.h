//
//  ViewController.h
//  Where am I
//
//  Created by zz on 25-6-1.
//  Copyright (c) 2025年 ht. All rights reserved.
//

#import <UIKit/UIKit.h>
#import <CoreLocation/CoreLocation.h>

@interface ViewController : UIViewController

@property (nonatomic, strong) CLLocationManager *locationManager;
@property (nonatomic, weak) IBOutlet UIButton *getLocation;
@property (nonatomic, weak) IBOutlet UILabel *Label_latitude;
@property (nonatomic, weak) IBOutlet UILabel *Label_longitude;

- (IBAction)getLocationButtonTapped:(id)sender;


@end
