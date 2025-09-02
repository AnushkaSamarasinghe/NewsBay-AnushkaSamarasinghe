//
//  Handlers.swift
//  NewsBay
//
//  Created by Anushka Samarasinghe on 2025-08-30.
//

import Foundation

public typealias CompletionHandler = (_ status: Bool, _ message: String) -> ()
public typealias CompletionHandlerWithData = (_ status: Bool, _ code: Int, _ message: String, _ data: Any?) -> ()
