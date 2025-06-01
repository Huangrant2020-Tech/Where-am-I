//
//  ViewController.m
//  Where am I
//
//  Created by zz on 25-6-1.
//  Copyright (c) 2025年 ht. All rights reserved.
//

#import "ViewController.h"

@interface ViewController ()

@end

@implementation ViewController

- (void)viewDidLoad
{
    [super viewDidLoad];
	self.locationManager = [[CLLocationManager alloc] init];
    self.locationManager.delegate = self;
    self.locationManager.desiredAccuracy = kCLLocationAccuracyBest;
}

-(IBAction)getLocationButtonTapped:(id)sender
{
    self.getLocation.enabled = NO;
    
    [self.locationManager startUpdatingLocation];
}

- (void)locationManager:(CLLocationManager *)manager didUpdateLocations:(NSArray *)locations
{
    CLLocation *currentLocation = [locations lastObject];
    
    CLLocationCoordinate2D coordinate = currentLocation.coordinate;
    double latitude = coordinate.latitude;
    double longitude = coordinate.longitude;
    
    self.Label_latitude.text = [NSString stringWithFormat:@"latitude: %.6f", latitude];
    self.Label_longitude.text = [NSString stringWithFormat:@"longitude: %.6f", longitude];
    
    [self.locationManager stopUpdatingLocation];
    
    self.getLocation.enabled = YES;
}

- (void)didReceiveMemoryWarning
{
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}

@end
