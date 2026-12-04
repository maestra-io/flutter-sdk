//
//  NotificationViewController.swift
//  MaestraNotificationContentExtension
//
//  Created by Dmitry Erofeev on 24.04.2024.
//

import UIKit
import UserNotifications
import UserNotificationsUI
import MaestraNotifications

class NotificationViewController: UIViewController, UNNotificationContentExtension {

  lazy var maestraService = MaestraNotificationService()

  func didReceive(_ notification: UNNotification) {
    maestraService.didReceive(notification: notification, viewController: self, extensionContext: extensionContext)
  }

}
