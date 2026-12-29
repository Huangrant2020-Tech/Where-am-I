#import "RootViewController.h"

static UILabel *GPSLabel(CGRect frame, CGFloat size, BOOL bold)
{
    UILabel *label = [[UILabel alloc] initWithFrame:frame];
    label.backgroundColor = [UIColor clearColor];
    label.font = bold ? [UIFont boldSystemFontOfSize:size] : [UIFont systemFontOfSize:size];
    label.textColor = [UIColor whiteColor];
    return label;
}

@implementation RootViewController

- (void)viewDidLoad
{
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor blackColor];
    CGRect screen = [[UIScreen mainScreen] bounds];
    CGFloat w = screen.size.width;
    CGFloat h = screen.size.height;

    UILabel *title = GPSLabel(CGRectMake(0, 30, w, 36), 24, YES);
    title.text = NSLocalizedString(@"Title", nil);
    title.textAlignment = NSTextAlignmentCenter;
    [self.view addSubview:title];

    _statusLabel = GPSLabel(CGRectMake(0, 72, w, 22), 14, NO);
    _statusLabel.textAlignment = NSTextAlignmentCenter;
    [self.view addSubview:_statusLabel];

    NSArray *names = @[NSLocalizedString(@"Latitude", nil),
                       NSLocalizedString(@"Longitude", nil),
                       NSLocalizedString(@"Altitude", nil)];
    CGFloat y = h > 500 ? 140 : 110;
    for (NSString *name in names) {
        UILabel *cap = GPSLabel(CGRectMake(24, y, w - 48, 18), 13, NO);
        cap.text = name;
        [self.view addSubview:cap];
        y += 22;
        UILabel *val = GPSLabel(CGRectMake(24, y, w - 48, 40), 30, YES);
        val.text = @"--";
        [self.view addSubview:val];
        if ([name isEqualToString:names[0]]) _latLabel = val;
        else if ([name isEqualToString:names[1]]) _lonLabel = val;
        else _altLabel = val;
        y += 72;
    }

    UILabel *disclaimer = GPSLabel(CGRectMake(16, h - 46, w - 32, 36), 11, NO);
    disclaimer.text = NSLocalizedString(@"Disclaimer", nil);
    disclaimer.textAlignment = NSTextAlignmentCenter;
    disclaimer.numberOfLines = 0;
    disclaimer.adjustsFontSizeToFitWidth = YES;
    disclaimer.minimumFontSize = 9.0;
    [self.view addSubview:disclaimer];

    _refreshButton = [UIButton buttonWithType:UIButtonTypeCustom];
    _refreshButton.frame = CGRectMake((w - 160) / 2, h - 100, 160, 44);
    _refreshButton.backgroundColor = [UIColor clearColor];
    _refreshButton.layer.borderWidth = 1.0;
    _refreshButton.layer.borderColor = [UIColor whiteColor].CGColor;
    _refreshButton.layer.cornerRadius = 6.0;
    [_refreshButton setTitle:NSLocalizedString(@"Refresh", nil) forState:UIControlStateNormal];
    [_refreshButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    [_refreshButton setTitleColor:[UIColor lightGrayColor] forState:UIControlStateHighlighted];
    [_refreshButton addTarget:self action:@selector(refresh:) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:_refreshButton];

    [self refreshStatus];
}

- (void)refreshStatus
{
    if (![CLLocationManager locationServicesEnabled]) {
        _statusLabel.text = NSLocalizedString(@"ServiceOff", nil);
        return;
    }
    CLAuthorizationStatus auth = [CLLocationManager authorizationStatus];
    if (auth == kCLAuthorizationStatusDenied || auth == kCLAuthorizationStatusRestricted) {
        _statusLabel.text = NSLocalizedString(@"Denied", nil);
    } else {
        _statusLabel.text = nil;
    }
}

- (void)refresh:(UIButton *)sender
{
    if (![CLLocationManager locationServicesEnabled]) {
        [[[UIAlertView alloc] initWithTitle:NSLocalizedString(@"ServiceOff", nil)
                                    message:nil
                                   delegate:nil
                          cancelButtonTitle:NSLocalizedString(@"OK", nil)
                          otherButtonTitles:nil] show];
        return;
    }
    if (!_manager) {
        _manager = [[CLLocationManager alloc] init];
        _manager.delegate = self;
        _manager.desiredAccuracy = kCLLocationAccuracyBest;
        _manager.distanceFilter = kCLDistanceFilterNone;
        _manager.pausesLocationUpdatesAutomatically = NO;
    }
    [_manager stopUpdatingLocation];
    _statusLabel.text = NSLocalizedString(@"Locating", nil);
    [_manager startUpdatingLocation];
}

- (void)locationManager:(CLLocationManager *)manager
     didUpdateLocations:(NSArray *)locations
{
    CLLocation *loc = [locations lastObject];
    if (!loc || loc.horizontalAccuracy < 0) return;
    [_manager stopUpdatingLocation];

    _latLabel.text = [NSString stringWithFormat:@"%.6f°", loc.coordinate.latitude];
    _lonLabel.text = [NSString stringWithFormat:@"%.6f°", loc.coordinate.longitude];
    _altLabel.text = [NSString stringWithFormat:@"%.1f m", loc.altitude];
    [self refreshStatus];
}

- (void)locationManager:(CLLocationManager *)manager
       didFailWithError:(NSError *)error
{
    [_manager stopUpdatingLocation];
    if (error.code == kCLErrorDenied) {
        [self refreshStatus];
    } else {
        _statusLabel.text = [NSString stringWithFormat:NSLocalizedString(@"Failed", nil), (int)error.code];
    }
}

- (void)locationManager:(CLLocationManager *)manager
didChangeAuthorizationStatus:(CLAuthorizationStatus)status
{
    [self refreshStatus];
}

- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)orientation
{
    return (orientation == UIInterfaceOrientationPortrait);
}

@end
