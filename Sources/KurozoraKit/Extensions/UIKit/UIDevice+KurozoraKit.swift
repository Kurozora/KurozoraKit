//
//  KurozoraKit+UIDevice.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 06/04/2020.
//  MIT License
//

#if canImport(UIKit) && !os(watchOS)
import UIKit

// MARK: - Model
extension UIDevice {
	// MARK: - Properties
	/// The device's model name in a readable form.
	static let modelName: String = {
		var systemInfo = utsname()
		uname(&systemInfo)
		let machineMirror = Mirror(reflecting: systemInfo.machine)
		let machineIdentifier = machineMirror.children.reduce("") { identifier, element in
			guard let value = element.value as? Int8, value != 0 else { return identifier }
			return identifier + String(UnicodeScalar(UInt8(value)))
		}
		let identifier = UIDevice.macModelIdentifier ?? machineIdentifier

		/// Maps the given identifier to a device name.
		///
		/// - Parameter identifier: The identifier used to map to a device name.
		///
		/// - Returns: the mapped device name. If no device with the given identifier is found then the `identifier` is returned.
		func mapToDevice(identifier: String) -> String {
			#if os(iOS)
			switch identifier {
			// iPod
			case "iPod1,1":												return "iPod touch"
			case "iPod2,1":												return "iPod touch (2nd generation)"
			case "iPod3,1":												return "iPod touch (3rd generation)"
			case "iPod4,1":												return "iPod touch (4th generation)"
			case "iPod5,1":												return "iPod touch (5th generation)"
			case "iPod7,1":												return "iPod touch (6th generation)"
			case "iPod9,1":												return "iPod touch (7th generation)"
			// iPhone
			case "iPhone1,1":											return "iPhone 2G"
			case "iPhone1,2":											return "iPhone 3G"
			case "iPhone2,1":											return "iPhone 3GS"
			case "iPhone3,1", "iPhone3,2", "iPhone3,3":					return "iPhone 4"
			case "iPhone4,1":											return "iPhone 4s"
			case "iPhone5,1", "iPhone5,2":								return "iPhone 5"
			case "iPhone5,3", "iPhone5,4":								return "iPhone 5c"
			case "iPhone6,1", "iPhone6,2":								return "iPhone 5s"
			case "iPhone7,2":											return "iPhone 6"
			case "iPhone7,1":											return "iPhone 6 Plus"
			case "iPhone8,1":											return "iPhone 6s"
			case "iPhone8,2":											return "iPhone 6s Plus"
			case "iPhone8,4":											return "iPhone SE (1st generation)"
			case "iPhone9,1", "iPhone9,3":								return "iPhone 7"
			case "iPhone9,2", "iPhone9,4":								return "iPhone 7 Plus"
			case "iPhone10,1", "iPhone10,4":							return "iPhone 8"
			case "iPhone10,2", "iPhone10,5":							return "iPhone 8 Plus"
			case "iPhone10,3", "iPhone10,6":							return "iPhone X"
			case "iPhone11,2":											return "iPhone XS"
			case "iPhone11,4", "iPhone11,6":							return "iPhone XS Max"
			case "iPhone11,8":											return "iPhone XR"
			case "iPhone12,1":											return "iPhone 11"
			case "iPhone12,3":											return "iPhone 11 Pro"
			case "iPhone12,5":											return "iPhone 11 Pro Max"
			case "iPhone12,8":											return "iPhone SE (2nd generation)"
			case "iPhone13,1":											return "iPhone 12 mini"
			case "iPhone13,2":											return "iPhone 12"
			case "iPhone13,3":											return "iPhone 12 Pro"
			case "iPhone13,4":											return "iPhone 12 Pro Max"
			case "iPhone14,2":											return "iPhone 13 Pro"
			case "iPhone14,3":											return "iPhone 13 Pro Max"
			case "iPhone14,4":											return "iPhone 13 mini"
			case "iPhone14,5":											return "iPhone 13"
			case "iPhone14,6":											return "iPhone SE (3rd generation)"
			case "iPhone14,7":											return "iPhone 14"
			case "iPhone14,8":											return "iPhone 14 Plus"
			case "iPhone15,2":											return "iPhone 14 Pro"
			case "iPhone15,3":											return "iPhone 14 Pro Max"
			case "iPhone15,4":											return "iPhone 15"
			case "iPhone15,5":											return "iPhone 15 Plus"
			case "iPhone16,1":											return "iPhone 15 Pro"
			case "iPhone16,2":											return "iPhone 15 Pro Max"
			case "iPhone17,1": 											return "iPhone 16 Pro"
			case "iPhone17,2": 											return "iPhone 16 Pro Max"
			case "iPhone17,3":											return "iPhone 16"
			case "iPhone17,4":											return "iPhone 16 Plus"
			case "iPhone17,5":											return "iPhone 16e"
			case "iPhone18,1":											return "iPhone 17 Pro"
			case "iPhone18,2":											return "iPhone 17 Pro Max"
			case "iPhone18,3":											return "iPhone 17"
			case "iPhone18,4":											return "iPhone Air"
			case "iPhone18,5":											return "iPhone 17e"
			case "iPhone19,2":											return "iPhone 18 Pro"
			case "iPhone19,3", "iPhone19,7":							return "iPhone 18 Pro Max"
			case "iPhone19,4":											return "iPhone Duo"
			// iPad
			case "iPad1,1", "iPad1,2":									return "iPad"
			case "iPad2,1", "iPad2,2", "iPad2,3", "iPad2,4":			return "iPad 2"
			case "iPad2,5", "iPad2,6", "iPad2,7":						return "iPad mini"
			case "iPad3,1", "iPad3,2", "iPad3,3":						return "iPad (3rd generation)"
			case "iPad3,4", "iPad3,5", "iPad3,6":						return "iPad (4th generation)"
			case "iPad4,1", "iPad4,2", "iPad4,3":						return "iPad Air"
			case "iPad4,4", "iPad4,5", "iPad4,6":						return "iPad mini 2"
			case "iPad4,7", "iPad4,8", "iPad4,9":						return "iPad mini 3"
			case "iPad5,1", "iPad5,2":									return "iPad mini 4"
			case "iPad5,3", "iPad5,4":									return "iPad Air 2"
			case "iPad6,3", "iPad6,4":									return "iPad Pro (9.7-inch)"
			case "iPad6,7", "iPad6,8":									return "iPad Pro (12.9-inch) (1st generation)"
			case "iPad6,11", "iPad6,12":								return "iPad (5th generation)"
			case "iPad7,1", "iPad7,2":									return "iPad Pro (12.9-inch) (2nd generation)"
			case "iPad7,3", "iPad7,4":									return "iPad Pro (10.5-inch)"
			case "iPad7,5", "iPad7,6":									return "iPad (6th generation)"
			case "iPad7,11", "iPad7,12":								return "iPad (7th generation)"
			case "iPad8,1", "iPad8,2", "iPad8,3", "iPad8,4":			return "iPad Pro (11-inch) (1st generation)"
			case "iPad8,5", "iPad8,6", "iPad8,7", "iPad8,8":			return "iPad Pro (12.9-inch) (3rd generation)"
			case "iPad8,9", "iPad8,10":									return "iPad Pro (11-inch) (2nd generation)"
			case "iPad8,11", "iPad8,12":								return "iPad Pro (12.9-inch) (4th generation)"
			case "iPad11,1", "iPad11,2":								return "iPad mini (5th generation)"
			case "iPad11,3", "iPad11,4":								return "iPad Air (3rd generation)"
			case "iPad11,6", "iPad11,7":								return "iPad (8th generation)"
			case "iPad12,1", "iPad12,2":								return "iPad (9th generation)"
			case "iPad13,1", "iPad13,2":								return "iPad Air (4th generation)"
			case "iPad13,4", "iPad13,5", "iPad13,6", "iPad13,7": 		return "iPad Pro (11-inch) (3rd generation)"
			case "iPad13,8", "iPad13,9", "iPad13,10", "iPad13,11":		return "iPad Pro (12.9-inch) (5th generation)"
			case "iPad13,16", "iPad13,17":								return "iPad Air (5th generation)"
			case "iPad13,18", "iPad13,19":								return "iPad (10th generation)"
			case "iPad14,1", "iPad14,2":								return "iPad mini (6th generation)"
			case "iPad14,3", "iPad14,4":								return "iPad Pro (11-inch) (4th generation)"
			case "iPad14,5", "iPad14,6":								return "iPad Pro (12.9-inch) (6th generation)"
			case "iPad14,8", "iPad14,9":								return "iPad Air (11-inch) (M2)"
			case "iPad14,10", "iPad14,11":								return "iPad Air (13-inch) (M2)"
			case "iPad16,1", "iPad16,2":								return "iPad mini (A17 Pro)"
			case "iPad16,3", "iPad16,4":								return "iPad Pro (11-inch) (M4)"
			case "iPad16,5", "iPad16,6":								return "iPad Pro (13-inch) (M4)"
			case "iPad15,3", "iPad15,4":								return "iPad Air (11-inch) (M3)"
			case "iPad15,5", "iPad15,6":								return "iPad Air (13-inch) (M3)"
			case "iPad15,7", "iPad15,8":								return "iPad (A16)"
			case "iPad16,8", "iPad16,9":								return "iPad Air (11-inch) (M4)"
			case "iPad16,10", "iPad16,11":								return "iPad Air (13-inch) (M4)"
			case "iPad17,1", "iPad17,2":								return "iPad Pro (11-inch) (M5)"
			case "iPad17,3", "iPad17,4":								return "iPad Pro (13-inch) (M5)"
			case "iPad19,1", "iPad19,2":								return "iPad mini (A20 Pro)"
			// Apple TV
			case "AppleTV1,1":											return "Apple TV (1st generation)"
			case "AppleTV2,1":											return "Apple TV (2nd generation)"
			case "AppleTV3,1":											return "Apple TV (3rd generation)"
			case "AppleTV3,2":											return "Apple TV (3rd generation) (revision A)"
			case "AppleTV5,3":											return "Apple TV (4th generation)"
			case "AppleTV6,2":											return "Apple TV 4K"
			case "AppleTV11,1":											return "Apple TV 4K (2nd generation)"
			case "AppleTV14,1":											return "Apple TV 4K (3rd generation)"
			case "AppleTV18,1":											return "Apple TV 4K (4th generation)"
			// HomePod
			case "AudioAccessory1,1", "AudioAccessory1,2":				return "HomePod"
			case "AudioAccessory5,1":									return "HomePod mini"
			case "AudioAccessory6,1":									return "HomePod (2nd generation)"
			case "AudioAccessory11,1":									return "HomePod mini 2"
			// Apple HomeView
			case "HomeAccessory17,1", "HomeAccessory17,2":				return "Apple HomeView"
			// Apple Vision Pro
			case "RealityDevice14,1":									return "Apple Vision Pro"
			case "RealityDevice17,1":									return "Apple Vision Pro (M5)"
			// Mac
			case "MacBook9,1":											return "MacBook (Retina, 12-inch, Early 2016)"
			case "MacBook10,1":											return "MacBook (Retina, 12-inch, 2017)"
			case "MacBookAir7,1":										return "MacBook Air (11-inch, Early 2015)"
			case "MacBookAir7,2":										return "MacBook Air (13-inch, Early 2015 or 2017)"
			case "MacBookAir8,1":										return "MacBook Air (Retina, 13-inch, 2018)"
			case "MacBookAir8,2":										return "MacBook Air (Retina, 13-inch, 2019)"
			case "MacBookAir9,1":										return "MacBook Air (Retina, 13-inch, 2020)"
			case "MacBookAir10,1":										return "MacBook Air (M1, 2020)"
			case "Mac14,2":												return "MacBook Air (M2, 2022)"
			case "Mac14,15":											return "MacBook Air (15-inch, M2, 2023)"
			case "Mac15,12":											return "MacBook Air (13-inch, M3, 2024)"
			case "Mac15,13":											return "MacBook Air (15-inch, M3, 2024)"
			case "Mac16,12":											return "MacBook Air (13-inch, M4, 2025)"
			case "Mac16,13":											return "MacBook Air (15-inch, M4, 2025)"
			case "Mac17,3":												return "MacBook Air (13-inch, M5)"
			case "Mac17,4":												return "MacBook Air (15-inch, M5)"
			case "Mac17,5":												return "MacBook Neo"
			case "MacBookPro11,4", "MacBookPro11,5":					return "MacBook Pro (Retina, 15-inch, Mid 2015)"
			case "MacBookPro12,1":										return "MacBook Pro (Retina, 13-inch, Early 2015)"
			case "MacBookPro13,1":										return "MacBook Pro (13-inch, 2016, Two Thunderbolt 3 ports)"
			case "MacBookPro13,2":										return "MacBook Pro (13-inch, 2016, Four Thunderbolt 3 ports)"
			case "MacBookPro13,3":										return "MacBook Pro (15-inch, 2016)"
			case "MacBookPro14,1":										return "MacBook Pro (13-inch, 2017, Two Thunderbolt 3 ports)"
			case "MacBookPro14,2":										return "MacBook Pro (13-inch, 2017, Four Thunderbolt 3 ports)"
			case "MacBookPro14,3":										return "MacBook Pro (15-inch, 2017)"
			case "MacBookPro15,1", "MacBookPro15,3":					return "MacBook Pro (15-inch, 2018 or 2019)"
			case "MacBookPro15,2":										return "MacBook Pro (13-inch, 2018 or 2019, Four Thunderbolt 3 ports)"
			case "MacBookPro15,4":										return "MacBook Pro (13-inch, 2019, Two Thunderbolt 3 ports)"
			case "MacBookPro16,1", "MacBookPro16,4":					return "MacBook Pro (16-inch, 2019)"
			case "MacBookPro16,2":										return "MacBook Pro (13-inch, 2020, Four Thunderbolt 3 ports)"
			case "MacBookPro16,3":										return "MacBook Pro (13-inch, 2020, Two Thunderbolt 3 ports)"
			case "MacBookPro17,1":										return "MacBook Pro (13-inch, M1, 2020)"
			case "MacBookPro18,1":										return "MacBook Pro (16-inch, M1 Pro, 2021)"
			case "MacBookPro18,2":										return "MacBook Pro (16-inch, M1 Max, 2021)"
			case "MacBookPro18,3":										return "MacBook Pro (14-inch, M1 Pro, 2021)"
			case "MacBookPro18,4":										return "MacBook Pro (14-inch, M1 Max, 2021)"
			case "Mac14,7":												return "MacBook Pro (13-inch, M2, 2022)"
			case "Mac14,9":												return "MacBook Pro (14-inch, M2 Pro, 2023)"
			case "Mac14,5":												return "MacBook Pro (14-inch, M2 Max, 2023)"
			case "Mac14,10":											return "MacBook Pro (16-inch, M2 Pro, 2023)"
			case "Mac14,6":												return "MacBook Pro (16-inch, M2 Max, 2023)"
			case "Mac15,3":												return "MacBook Pro (14-inch, M3, Nov 2023)"
			case "Mac15,6":												return "MacBook Pro (14-inch, M3 Pro, Nov 2023)"
			case "Mac15,8", "Mac15,10":									return "MacBook Pro (14-inch, M3 Max, Nov 2023)"
			case "Mac15,7":												return "MacBook Pro (16-inch, M3 Pro, Nov 2023)"
			case "Mac15,9", "Mac15,11":									return "MacBook Pro (16-inch, M3 Max, Nov 2023)"
			case "Mac16,1":												return "MacBook Pro (14-inch, M4, 2024)"
			case "Mac16,8":												return "MacBook Pro (14-inch, M4 Pro, 2024)"
			case "Mac16,6":												return "MacBook Pro (14-inch, M4 Max, 2024)"
			case "Mac16,7":												return "MacBook Pro (16-inch, M4 Pro, 2024)"
			case "Mac16,5":												return "MacBook Pro (16-inch, M4 Max, 2024)"
			case "Mac17,2":												return "MacBook Pro (14-inch, M5)"
			case "Mac17,9":												return "MacBook Pro (14-inch, M5 Pro)"
			case "Mac17,7":												return "MacBook Pro (14-inch, M5 Max)"
			case "Mac17,8":												return "MacBook Pro (16-inch, M5 Pro)"
			case "Mac17,6":												return "MacBook Pro (16-inch, M5 Max)"
			case "Mac17,13":											return "MacBook Pro (14-inch PROLED XDR, M5 Pro)"
			case "Mac17,11":											return "MacBook Pro (14-inch PROLED XDR, M5 Max)"
			case "Mac17,12":											return "MacBook Pro (16-inch PROLED XDR, M5 Pro)"
			case "Mac17,10":											return "MacBook Pro (16-inch PROLED XDR, M5 Max)"
			case "Mac18,1":												return "MacBook Pro (14-inch, M6)"
			case "iMac16,1":											return "iMac (21.5-inch, Late 2015)"
			case "iMac16,2":											return "iMac (Retina 4K, 21.5-inch, Late 2015)"
			case "iMac17,1":											return "iMac (Retina 5K, 27-inch, Late 2015)"
			case "iMac18,1":											return "iMac (21.5-inch, 2017)"
			case "iMac18,2":											return "iMac (Retina 4K, 21.5-inch, 2017)"
			case "iMac18,3":											return "iMac (Retina 5K, 27-inch, 2017)"
			case "iMacPro1,1":											return "iMac Pro (2017)"
			case "iMac19,1":											return "iMac (Retina 5K, 27-inch, 2019)"
			case "iMac19,2":											return "iMac (Retina 4K, 21.5-inch, 2019)"
			case "iMac20,1", "iMac20,2":								return "iMac (Retina 5K, 27-inch, 2020)"
			case "iMac21,1", "iMac21,2":								return "iMac (24-inch, M1, 2021)"
			case "Mac15,4", "Mac15,5":									return "iMac (24-inch, M3, 2023)"
			case "Mac16,2", "Mac16,3":									return "iMac (24-inch, M4, 2024)"
			case "Mac18,2":												return "iMac (24-inch, M6)"
			case "Macmini7,1":											return "Mac mini (Late 2014)"
			case "Macmini8,1":											return "Mac mini (2018)"
			case "Macmini9,1":											return "Mac mini (M1, 2020)"
			case "Mac14,3":												return "Mac mini (M2, 2023)"
			case "Mac14,12":											return "Mac mini (M2 Pro, 2023)"
			case "Mac16,10":											return "Mac mini (M4, 2024)"
			case "Mac16,11":											return "Mac mini (M4 Pro, 2024)"
			case "Mac17,16":											return "Mac mini (M5 Pro)"
			case "Mac18,5":												return "Mac mini (M6)"
			case "Mac13,1":												return "Mac Studio (M1 Max, 2022)"
			case "Mac13,2":												return "Mac Studio (M1 Ultra, 2022)"
			case "Mac14,13":											return "Mac Studio (M2 Max, 2023)"
			case "Mac14,14":											return "Mac Studio (M2 Ultra, 2023)"
			case "Mac15,14":											return "Mac Studio (M3 Ultra, 2025)"
			case "Mac16,9":												return "Mac Studio (M4 Max, 2025)"
			case "Mac17,14":											return "Mac Studio (M5 Max)"
			case "Mac17,15":											return "Mac Studio (M5 Ultra)"
			case "MacPro6,1":											return "Mac Pro (Late 2013)"
			case "MacPro7,1":											return "Mac Pro (2019)"
			case "Mac14,8":												return "Mac Pro (2023)"
			// Simulator
			case "arm64", "i386", "x86_64":
				if let simulatorIdentifier = ProcessInfo().environment["SIMULATOR_MODEL_IDENTIFIER"] {
					return "Simulator \(mapToDevice(identifier: simulatorIdentifier))"
				}
				return identifier
			default:													return identifier
			}
			#elseif os(watchOS)
			switch identifier {
			// Apple Watch
			case "Watch1,1", "Watch1,2":								return "Apple Watch"
			case "Watch2,3", "Watch2,4":								return "Apple Watch Series 2"
			case "Watch2,6", "Watch2,7":								return "Apple Watch Series 1"
			case "Watch3,1", "Watch3,2", "Watch3,3", "Watch3,4":		return "Apple Watch Series 3"
			case "Watch4,1", "Watch4,2", "Watch4,3", "Watch4,4":		return "Apple Watch Series 4"
			case "Watch5,1", "Watch5,2", "Watch5,3", "Watch5,4":		return "Apple Watch Series 5"
			case "Watch5,9", "Watch5,10", "Watch5,11", "Watch5,12":		return "Apple Watch SE"
			case "Watch6,1", "Watch6,2", "Watch6,3", "Watch6,4":		return "Apple Watch Series 6"
			case "Watch6,6", "Watch6,7", "Watch6,8", "Watch6,9":		return "Apple Watch Series 7"
			case "Watch6,10", "Watch6,11", "Watch6,12", "Watch6,13":	return "Apple Watch SE (2nd generation)"
			case "Watch6,14", "Watch6,15", "Watch6,16", "Watch6,17":	return "Apple Watch Series 8"
			case "Watch6,18":											return "Apple Watch Ultra"
			case "Watch7,1", "Watch7,2", "Watch7,3", "Watch7,4":		return "Apple Watch Series 9"
			case "Watch7,5":											return "Apple Watch Ultra 2"

			case "Watch7,8", "Watch7,9", "Watch7,10", "Watch7,11":		return "Apple Watch Series 10"
			case "Watch7,12":											return "Apple Watch Ultra 3"
			case "Watch7,13", "Watch7,14", "Watch7,15", "Watch7,16":	return "Apple Watch SE (3rd generation)"
			case "Watch7,17", "Watch7,18", "Watch7,19", "Watch7,20":	return "Apple Watch Series 11"
			case "Watch8,1":											return "Apple Watch Ultra 4"
			case "Watch8,2", "Watch8,3", "Watch8,4", "Watch8,5":		return "Apple Watch Series 12"
			case "arm64", "i386", "x86_64":
				if let simulatorIdentifier = ProcessInfo().environment["SIMULATOR_MODEL_IDENTIFIER"] {
					return "Simulator \(mapToDevice(identifier: simulatorIdentifier))"
				}
				return identifier
			default:													return identifier
			}
			#elseif os(tvOS)
			switch identifier {
			case "AppleTV5,3":											return "Apple TV 4"
			case "AppleTV6,2":											return "Apple TV 4K"
			case "AppleTV11,1":											return "Apple TV 4K (2nd generation)"
			case "AppleTV14,1":											return "Apple TV 4K (3rd generation)"
			case "AppleTV18,1":											return "Apple TV 4K (4th generation)"
			case "arm64", "i386", "x86_64":
				if let simulatorIdentifier = ProcessInfo().environment["SIMULATOR_MODEL_IDENTIFIER"] {
					return "Simulator \(mapToDevice(identifier: simulatorIdentifier))"
				}
				return identifier
			default:													return identifier
			}
			#elseif os(visionOS)
			switch identifier {
			case "RealityDevice14,1":									return "Apple Vision Pro"
			case "RealityDevice17,1":									return "Apple Vision Pro (M5)"
			default:													return identifier
			}
			#endif
		}

		return mapToDevice(identifier: identifier)
	}()

	/// The model identifier of the Mac the app runs on.
	private static var macModelIdentifier: String? {
		#if os(iOS)
		guard ProcessInfo.processInfo.isMacCatalystApp else { return nil }

		var size = 0
		guard sysctlbyname("hw.model", nil, &size, nil, 0) == 0, size > 0 else { return nil }

		var model = [UInt8](repeating: 0, count: size)
		guard sysctlbyname("hw.model", &model, &size, nil, 0) == 0 else { return nil }

		return String(decoding: model.prefix { $0 != 0 }, as: UTF8.self)
		#else
		return nil
		#endif
	}

	/// The device's operating system name in a common form.
	///
	/// For example, "Mac OS X" becomes "macOS".
	static let commonSystemName: String = {
		let systemName = UIDevice.current.systemName
		switch systemName {
		case "Mac OS X", "OS X":
			return "macOS"
		case "iPhone OS", "iOS":
			return "iOS"
		default:
			return systemName
		}
	}()
}
#endif
