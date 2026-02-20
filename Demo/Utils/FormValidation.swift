//
//  FormValidation.swift
//  Demo
//
//  Created by Alexandros Athanasiadis on 2/9/20.
//  Copyright © 2020 Alexandros Athanasiadis. All rights reserved.
//

import Foundation
import UIKit

protocol ValidatorConvertible {
    func validated(_ value: String) throws -> String
}

enum ValidatorType {
    case email
    case password
}

enum ValidatorFactory {
    static func validatorFor(type: ValidatorType) -> ValidatorConvertible {
        switch type {
        case .email: return EmailValidator()
        case .password: return PasswordValidator()
        }
    }
}

class ValidationError: Error {
    var message: String

    init(_ message: String) {
        self.message = message
    }
}

struct EmailValidator: ValidatorConvertible {
    func validated(_ value: String) throws -> String {
        guard !value.isEmpty else { throw ValidationError(Constants.formValidationErrorEmailRequired) }
        do {
            if try NSRegularExpression(pattern: Constants.formValidationEmailRegex,
                                       options: .caseInsensitive).firstMatch(
                                        in: value,
                                        options: [],
                                        range: NSRange(location: 0, length: value.count)) == nil {
                throw ValidationError(Constants.formValidationErrorEmailInvalid)
            }
        } catch {
            throw ValidationError(Constants.formValidationErrorEmailInvalid)
        }
        return value
    }
}

struct PasswordValidator: ValidatorConvertible {
    func validated(_ value: String) throws -> String {
        guard !value.isEmpty else {throw ValidationError(Constants.formValidationErrorPasswordRequired)}
        return value
    }
}
