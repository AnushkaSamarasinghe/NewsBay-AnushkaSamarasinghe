//
//  Logger.swift
//  NewsBay
//
//  Created by Anushka Samarasinghe on 2025-08-30.
//

import Foundation

enum LogType: String{
case error
case warning
case success
case action
case canceled
case info
}

class Logger{

 static func log( logType:LogType, message:String){
        switch logType {
        case LogType.error:
            print("\n❤️Error----------------------------❤️\n\(message)\n❤️----------------------------❤️")

        case LogType.warning:
            print("\n📙 Warning: \(message)\n")
        case LogType.success:
            
            print("\n💚Success----------------------------💚\n\(message)\n💚----------------------------💚")
        case LogType.action:
            print("\n📘 Action: \(message)\n")
        case LogType.canceled:
            print("\n📓 Cancelled: \(message)\n")
            
        case LogType.info:
            
            print("\n📘Info----------------------------📘\n\(message)\n📘----------------------------📘")
            
        }
    }

}
