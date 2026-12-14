//  Ciphering.swift

import Foundation

/// A type that can encrypt and decrypt the values of secure toggles
///
/// Implementations must be able to decrypt whatever they encrypt, and should
/// throw if the value can't be processed (e.g. a wrong key or corrupted data). 
public protocol Ciphering: Sendable {
    /// Encrypts a plaintext value.
    ///
    /// - Parameter value: The plaintext value to encrypt.
    /// - Returns: The encrypted value, encoded as a string.
    /// - Throws: An error if the value can't be encrypted.
    func encrypt(_ value: String) throws -> String
    
    /// Decrypts a value previously produced by `encrypt(_:)`.
    ///
    /// - Parameter value: The encrypted value to decrypt.
    /// - Returns: The decrypted plaintext value.
    /// - Throws: An error if the value can't be decrypted.
    func decrypt(_ value: String) throws -> String
}
